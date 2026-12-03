	.file	"folders_cpp.cpp"
	.text
#APP
	.globl _ZSt21ios_base_library_initv
#NO_APP
	.section	.text._ZNSt15_Sp_counted_ptrIDnLN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv,"axG",@progbits,_ZNSt15_Sp_counted_ptrIDnLN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt15_Sp_counted_ptrIDnLN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.type	_ZNSt15_Sp_counted_ptrIDnLN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv, @function
_ZNSt15_Sp_counted_ptrIDnLN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv:
.LFB3817:
	.cfi_startproc
	endbr64
	ret
	.cfi_endproc
.LFE3817:
	.size	_ZNSt15_Sp_counted_ptrIDnLN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv, .-_ZNSt15_Sp_counted_ptrIDnLN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.section	.text._ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv,"axG",@progbits,_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.type	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv, @function
_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv:
.LFB6418:
	.cfi_startproc
	endbr64
	movq	(%rdi), %rax
	jmp	*8(%rax)
	.cfi_endproc
.LFE6418:
	.size	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv, .-_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.text
	.p2align 4
	.type	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_.isra.0, @function
_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_.isra.0:
.LFB8459:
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
	subq	$104, %rsp
	.cfi_def_cfa_offset 160
	movq	%fs:40, %rax
	movq	%rax, 88(%rsp)
	xorl	%eax, %eax
	cmpq	%rsi, %rdi
	je	.L4
	leaq	32(%rdi), %rax
	movq	%rdi, %r12
	cmpq	%rax, %rsi
	je	.L4
	leaq	64(%rsp), %r14
	leaq	48(%rdi), %r15
	movq	%rsi, 32(%rsp)
	movq	%r14, 40(%rsp)
	movq	%r15, %r13
	movq	%r14, 8(%rsp)
	jmp	.L69
	.p2align 4,,10
	.p2align 3
.L131:
	movq	%r13, %rdi
	movq	%rsi, (%rsp)
	call	memcmp@PLT
	movq	(%rsp), %rsi
	testl	%eax, %eax
	je	.L56
.L57:
	testl	%eax, %eax
	js	.L59
.L58:
	movq	%r14, %rcx
	movq	%r13, %rdi
	movq	%r12, %r14
	movq	16(%rsp), %r13
	leaq	16(%rcx), %rax
	movq	24(%rsp), %r12
	cmpq	%rax, %r15
	movq	8(%rsp), %rax
	je	.L130
	cmpq	%rax, %rdi
	je	.L61
	movq	%r14, %xmm0
	movq	16(%rcx), %rax
	movq	%rdi, (%rcx)
	movhps	64(%rsp), %xmm0
	movups	%xmm0, 8(%rcx)
	testq	%r15, %r15
	je	.L67
	movq	%r15, 48(%rsp)
	movq	%rax, 64(%rsp)
.L66:
	movq	$0, 56(%rsp)
	movq	8(%rsp), %rax
	movb	$0, (%r15)
	movq	48(%rsp), %rdi
	cmpq	%rax, %rdi
	je	.L68
	movq	64(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L68:
	leaq	16(%r13), %rbx
.L38:
	addq	$32, %r13
	cmpq	%rbx, 32(%rsp)
	je	.L4
.L69:
	movq	-8(%r13), %r14
	movq	8(%r12), %rbx
	movq	%r13, %r15
	movq	-16(%r13), %rdi
	movq	(%r12), %rsi
	cmpq	%rbx, %r14
	movq	%rbx, %rdx
	cmovbe	%r14, %rdx
	testq	%rdx, %rdx
	je	.L7
	movq	%rdi, (%rsp)
	call	memcmp@PLT
	movq	(%rsp), %rdi
	testl	%eax, %eax
	je	.L7
.L8:
	testl	%eax, %eax
	js	.L10
.L9:
	movq	8(%rsp), %rax
	movq	%rax, 48(%rsp)
	cmpq	%r13, %rdi
	je	.L39
	.p2align 4,,10
	.p2align 3
.L134:
	movq	0(%r13), %rax
	movq	%rdi, 48(%rsp)
	movq	%rax, 64(%rsp)
.L40:
	movq	%r14, 56(%rsp)
	leaq	-32(%r13), %rbx
	movq	%r13, -16(%r13)
	movq	$0, -8(%r13)
	movb	$0, 0(%r13)
	movq	%r13, 16(%rsp)
	movq	%rdi, %r13
	movq	%r12, 24(%rsp)
	movq	%r14, %r12
	.p2align 4,,10
	.p2align 3
.L47:
	movq	-8(%rbx), %rbp
	movq	%r12, %rdx
	movq	-16(%rbx), %rsi
	leaq	16(%rbx), %r14
	cmpq	%r12, %rbp
	cmovbe	%rbp, %rdx
	testq	%rdx, %rdx
	jne	.L131
.L56:
	movq	%r12, %rdx
	movl	$2147483648, %eax
	subq	%rbp, %rdx
	cmpq	%rax, %rdx
	jge	.L58
	movabsq	$-2147483649, %rax
	cmpq	%rax, %rdx
	jle	.L59
	movl	%edx, %eax
	testl	%edx, %edx
	je	.L58
	jmp	.L57
	.p2align 4,,10
	.p2align 3
.L59:
	leaq	32(%rbx), %rax
	cmpq	%rax, %r15
	je	.L132
	cmpq	%rbx, %rsi
	je	.L49
	movq	(%rbx), %rax
	movq	32(%rbx), %rdx
	movq	%rsi, 16(%rbx)
	movq	%rbp, 24(%rbx)
	movq	%rax, 32(%rbx)
	testq	%r15, %r15
	je	.L55
	movq	%r15, -16(%rbx)
	movq	%rdx, (%rbx)
.L52:
	movq	$0, -8(%rbx)
	subq	$32, %rbx
	movb	$0, (%r15)
	movq	16(%rbx), %r15
	movq	48(%rsp), %r13
	movq	56(%rsp), %r12
	jmp	.L47
	.p2align 4,,10
	.p2align 3
.L132:
	cmpq	%rbx, %rsi
	je	.L49
	movq	(%rbx), %rax
	movq	%rsi, 16(%rbx)
	movq	%rbp, 24(%rbx)
	movq	%rax, 32(%rbx)
.L55:
	movq	%rbx, -16(%rbx)
	movq	%rbx, %r15
	jmp	.L52
	.p2align 4,,10
	.p2align 3
.L49:
	leaq	-16(%rbx), %rax
	cmpq	%rax, %r14
	je	.L72
	testq	%rbp, %rbp
	je	.L53
	cmpq	$1, %rbp
	je	.L133
	movq	%rbp, %rdx
	movq	%r15, %rdi
	call	memcpy@PLT
	movq	-8(%rbx), %rbp
	movq	16(%rbx), %r15
.L53:
	movq	%rbp, 24(%rbx)
	movb	$0, (%r15,%rbp)
	movq	-16(%rbx), %r15
	jmp	.L52
	.p2align 4,,10
	.p2align 3
.L7:
	movq	%r14, %rdx
	movl	$2147483648, %eax
	subq	%rbx, %rdx
	cmpq	%rax, %rdx
	jge	.L9
	movabsq	$-2147483649, %rax
	cmpq	%rax, %rdx
	jle	.L10
	movl	%edx, %eax
	testl	%edx, %edx
	jne	.L8
	movq	8(%rsp), %rax
	movq	%rax, 48(%rsp)
	cmpq	%r13, %rdi
	jne	.L134
.L39:
	movq	8(%rsp), %r8
	leaq	1(%r14), %rdx
	movq	%r13, %rax
	movq	%r8, %rsi
	cmpl	$8, %edx
	jnb	.L135
.L41:
	xorl	%ecx, %ecx
	testb	$4, %dl
	jne	.L136
.L44:
	testb	$2, %dl
	jne	.L137
.L45:
	andb	$1, %dl
	jne	.L138
.L46:
	movq	8(%rsp), %rdi
	jmp	.L40
	.p2align 4,,10
	.p2align 3
.L10:
	movq	8(%rsp), %rax
	movq	%rax, 48(%rsp)
	cmpq	%r13, %rdi
	je	.L11
	movq	0(%r13), %rax
	movq	%rdi, 48(%rsp)
	movq	%rax, 64(%rsp)
.L12:
	leaq	-16(%r13), %rdx
	movq	%r13, -16(%r13)
	leaq	16(%r13), %rbx
	subq	%r12, %rdx
	movq	%r14, 56(%rsp)
	movq	$0, -8(%r13)
	movb	$0, 0(%r13)
	testq	%rdx, %rdx
	jle	.L128
	leaq	-32(%r13), %rax
	movq	%rax, %rdi
	subq	%rdx, %rdi
	jmp	.L28
	.p2align 4,,10
	.p2align 3
.L14:
	cmpq	%rdx, %rax
	je	.L15
	movq	%rdx, 16(%rax)
	movq	-8(%rax), %rdx
	movq	32(%rax), %rsi
	movq	%rdx, 24(%rax)
	movq	(%rax), %rdx
	movq	%rdx, 32(%rax)
	testq	%rcx, %rcx
	je	.L27
	movq	%rcx, -16(%rax)
	movq	%rcx, %rdx
	movq	%rsi, (%rax)
.L18:
	movq	$0, -8(%rax)
	subq	$32, %rax
	movb	$0, (%rdx)
	cmpq	%rdi, %rax
	je	.L128
.L28:
	movq	16(%rax), %rcx
	leaq	32(%rax), %rsi
	movq	-16(%rax), %rdx
	cmpq	%rsi, %rcx
	jne	.L14
	cmpq	%rdx, %rax
	je	.L15
	movq	%rdx, 16(%rax)
	movq	-8(%rax), %rdx
	movq	%rdx, 24(%rax)
	movq	(%rax), %rdx
	movq	%rdx, 32(%rax)
.L27:
	movq	%rax, -16(%rax)
	movq	%rax, %rdx
	jmp	.L18
	.p2align 4,,10
	.p2align 3
.L15:
	movq	-8(%rax), %rdx
	testq	%rdx, %rdx
	je	.L19
	cmpq	$1, %rdx
	je	.L139
	cmpl	$8, %edx
	jnb	.L21
	testb	$4, %dl
	jne	.L140
	testl	%edx, %edx
	jne	.L141
	.p2align 4,,10
	.p2align 3
.L19:
	movq	%rdx, 24(%rax)
	movb	$0, (%rcx,%rdx)
	movq	-16(%rax), %rdx
	jmp	.L18
	.p2align 4,,10
	.p2align 3
.L128:
	movq	(%r12), %rax
	leaq	16(%r12), %rcx
	movq	%rax, %rdx
	cmpq	%rcx, %rax
	je	.L142
	movq	48(%rsp), %rcx
	movq	8(%rsp), %rdi
	movq	56(%rsp), %xmm0
	cmpq	%rdi, %rcx
	je	.L30
	movhps	64(%rsp), %xmm0
	movq	16(%r12), %rsi
	movq	%rcx, (%r12)
	movups	%xmm0, 8(%r12)
	testq	%rax, %rax
	je	.L36
	movq	%rax, 48(%rsp)
	movq	%rsi, 64(%rsp)
.L35:
	movq	$0, 56(%rsp)
	movq	8(%rsp), %rax
	movb	$0, (%rdx)
	movq	48(%rsp), %rdi
	cmpq	%rax, %rdi
	je	.L38
	movq	64(%rsp), %rax
	addq	$32, %r13
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
	cmpq	%rbx, 32(%rsp)
	jne	.L69
.L4:
	movq	88(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L143
	addq	$104, %rsp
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
.L130:
	.cfi_restore_state
	cmpq	%rax, %rdi
	je	.L61
	movq	%r14, %xmm0
	movq	%rdi, (%rcx)
	movhps	64(%rsp), %xmm0
	movups	%xmm0, 8(%rcx)
.L67:
	movq	8(%rsp), %rax
	movq	40(%rsp), %r15
	movq	%rax, 48(%rsp)
	movq	%r15, 8(%rsp)
	jmp	.L66
	.p2align 4,,10
	.p2align 3
.L133:
	movzbl	(%rsi), %eax
	movb	%al, (%r15)
	movq	-8(%rbx), %rbp
	movq	16(%rbx), %r15
	jmp	.L53
.L142:
	movq	48(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	56(%rsp), %xmm0
	cmpq	%rcx, %rdx
	je	.L30
	movq	%rdx, (%r12)
	movhps	64(%rsp), %xmm0
	movups	%xmm0, 8(%r12)
.L36:
	movq	8(%rsp), %rax
	movq	%rax, 48(%rsp)
	leaq	64(%rsp), %rax
	movq	%rax, 8(%rsp)
	movq	%rax, %rdx
	jmp	.L35
.L61:
	testq	%r14, %r14
	je	.L64
	cmpq	$1, %r14
	je	.L144
	movq	%rdi, %rsi
	movq	%r14, %rdx
	movq	%r15, %rdi
	movq	%rcx, (%rsp)
	call	memcpy@PLT
	movq	(%rsp), %rcx
.L64:
	movq	56(%rsp), %rax
	movq	(%rcx), %rdx
	movq	%rax, 8(%rcx)
	movb	$0, (%rdx,%rax)
	movq	48(%rsp), %r15
	jmp	.L66
.L139:
	movzbl	(%rax), %edx
	movb	%dl, (%rcx)
	movq	16(%rax), %rcx
	movq	-8(%rax), %rdx
	jmp	.L19
.L21:
	movq	(%rax), %rsi
	movq	%rax, %r10
	movq	%rsi, (%rcx)
	movl	%edx, %esi
	movq	-8(%rax,%rsi), %r8
	movq	%r8, -8(%rcx,%rsi)
	leaq	8(%rcx), %r8
	andq	$-8, %r8
	subq	%r8, %rcx
	subq	%rcx, %r10
	addl	%edx, %ecx
	andl	$-8, %ecx
	cmpl	$8, %ecx
	jb	.L126
	andl	$-8, %ecx
	xorl	%edx, %edx
.L25:
	movl	%edx, %esi
	addl	$8, %edx
	movq	(%r10,%rsi), %r9
	movq	%r9, (%r8,%rsi)
	cmpl	%ecx, %edx
	jb	.L25
.L126:
	movq	16(%rax), %rcx
	movq	-8(%rax), %rdx
	jmp	.L19
.L72:
	movq	%rsi, %r15
	jmp	.L52
.L138:
	movzbl	(%rax,%rcx), %eax
	movb	%al, (%rsi,%rcx)
	jmp	.L46
.L137:
	movzwl	(%rax,%rcx), %edi
	movw	%di, (%rsi,%rcx)
	addq	$2, %rcx
	jmp	.L45
.L136:
	movl	(%rax), %ecx
	movl	%ecx, (%rsi)
	movl	$4, %ecx
	jmp	.L44
.L135:
	movl	%edx, %edi
	xorl	%eax, %eax
	andl	$-8, %edi
.L42:
	movl	%eax, %ecx
	addl	$8, %eax
	movq	0(%r13,%rcx), %rsi
	movq	%rsi, (%r8,%rcx)
	cmpl	%edi, %eax
	jb	.L42
	movq	8(%rsp), %rcx
	leaq	(%rcx,%rax), %rsi
	addq	%r13, %rax
	jmp	.L41
.L141:
	movzbl	(%rax), %esi
	movb	%sil, (%rcx)
	testb	$2, %dl
	je	.L126
	movl	%edx, %edx
	movzwl	-2(%rax,%rdx), %esi
	movw	%si, -2(%rcx,%rdx)
	movq	16(%rax), %rcx
	movq	-8(%rax), %rdx
	jmp	.L19
.L30:
	movq	%xmm0, %rcx
	testq	%rcx, %rcx
	je	.L33
	subq	$1, %rcx
	je	.L145
	movd	%xmm0, %ecx
	movq	%rax, %rdi
	movq	8(%rsp), %rsi
	rep movsb
	movq	(%r12), %rax
	movq	56(%rsp), %xmm0
.L33:
	movq	%xmm0, %rcx
	movq	%xmm0, 8(%r12)
	movb	$0, (%rax,%rcx)
	movq	48(%rsp), %rdx
	jmp	.L35
.L11:
	movq	8(%rsp), %rdi
	leal	1(%r14), %ecx
	movq	%r13, %rsi
	rep movsb
	jmp	.L12
.L145:
	movzbl	64(%rsp), %edx
	movb	%dl, (%rax)
	movq	(%r12), %rax
	movq	56(%rsp), %xmm0
	jmp	.L33
.L144:
	movzbl	(%rdi), %eax
	movb	%al, (%r15)
	jmp	.L64
.L140:
	movl	(%rax), %esi
	movl	%edx, %edx
	movl	%esi, (%rcx)
	movl	-4(%rax,%rdx), %esi
	movl	%esi, -4(%rcx,%rdx)
	movq	16(%rax), %rcx
	movq	-8(%rax), %rdx
	jmp	.L19
.L143:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE8459:
	.size	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_.isra.0, .-_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_.isra.0
	.p2align 4
	.type	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_.isra.0, @function
_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_.isra.0:
.LFB8466:
	.cfi_startproc
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movq	%rsi, %r8
	movq	%rdx, %r15
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	movq	%rcx, %r14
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
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$120, %rsp
	.cfi_def_cfa_offset 176
	movq	%fs:40, %rax
	movq	%rax, 104(%rsp)
	xorl	%eax, %eax
	leaq	-1(%rdx), %rax
	movq	%rax, %rdi
	shrq	$63, %rdi
	addq	%rax, %rdi
	sarq	%rdi
	cmpq	%rdi, %rsi
	jge	.L147
	movq	%rsi, 40(%rsp)
	movq	%rsi, %r12
	movq	%r13, %r14
	movq	%rdx, 48(%rsp)
	movq	%rcx, 56(%rsp)
	movq	%rdi, 32(%rsp)
	jmp	.L159
	.p2align 4,,10
	.p2align 3
.L269:
	movq	%r13, %rdi
	movq	%r9, 24(%rsp)
	movq	%rcx, 16(%rsp)
	movq	%r11, 8(%rsp)
	movq	%rsi, (%rsp)
	call	memcmp@PLT
	movq	(%rsp), %rsi
	movq	8(%rsp), %r11
	testl	%eax, %eax
	movq	16(%rsp), %rcx
	movq	24(%rsp), %r9
	je	.L148
.L149:
	testl	%eax, %eax
	cmovs	%rsi, %r13
	cmovs	%r9, %rbp
	cmovs	%rcx, %rbx
	cmovs	%r11, %r15
.L150:
	salq	$5, %r12
	addq	%r14, %r12
	movq	(%r12), %rax
	leaq	16(%r12), %rdx
	cmpq	%rdx, %rax
	leaq	16(%rbx), %rdx
	je	.L267
	cmpq	%r13, %rdx
	je	.L152
	movq	%r13, (%r12)
	movq	16(%r12), %rsi
	movq	%rbp, 8(%r12)
	movq	16(%rbx), %rcx
	movq	%rcx, 16(%r12)
	testq	%rax, %rax
	je	.L216
	movq	%rax, (%rbx)
	movq	%rsi, 16(%rbx)
.L155:
	movq	$0, 8(%rbx)
	movb	$0, (%rax)
	movq	32(%rsp), %rax
	cmpq	%rax, %r15
	jge	.L268
	movq	%r15, %r12
.L159:
	leaq	1(%r12), %rbx
	leaq	(%rbx,%rbx), %r15
	salq	$6, %rbx
	leaq	-1(%r15), %r11
	addq	%r14, %rbx
	movq	%r11, %rcx
	movq	8(%rbx), %rbp
	movq	(%rbx), %r13
	salq	$5, %rcx
	addq	%r14, %rcx
	movq	8(%rcx), %r9
	movq	(%rcx), %rsi
	cmpq	%r9, %rbp
	movq	%r9, %rdx
	cmovbe	%rbp, %rdx
	testq	%rdx, %rdx
	jne	.L269
.L148:
	movq	%rbp, %rdx
	movl	$2147483648, %eax
	subq	%r9, %rdx
	cmpq	%rax, %rdx
	jge	.L150
	movabsq	$-2147483649, %rax
	cmpq	%rax, %rdx
	jle	.L213
	movl	%edx, %eax
	testl	%edx, %edx
	je	.L150
	jmp	.L149
	.p2align 4,,10
	.p2align 3
.L152:
	cmpq	%rbx, %r12
	je	.L215
	testq	%rbp, %rbp
	je	.L156
	cmpq	$1, %rbp
	je	.L270
	movq	%rbp, %rdx
	movq	%r13, %rsi
	movq	%rax, %rdi
	call	memcpy@PLT
	movq	8(%rbx), %rbp
	movq	(%r12), %rax
.L156:
	movq	%rbp, 8(%r12)
	movb	$0, (%rax,%rbp)
	movq	(%rbx), %rax
	jmp	.L155
	.p2align 4,,10
	.p2align 3
.L267:
	cmpq	%r13, %rdx
	je	.L152
	movq	%r13, (%r12)
	movq	%rbp, 8(%r12)
	movq	16(%rbx), %rax
	movq	%rax, 16(%r12)
	movq	%rdx, %rax
.L158:
	movq	%rax, (%rbx)
	jmp	.L155
	.p2align 4,,10
	.p2align 3
.L268:
	movq	%r15, %rbp
	movq	%r14, %r13
	movq	40(%rsp), %r8
	movq	48(%rsp), %r15
	movq	56(%rsp), %r14
.L160:
	testb	$1, %r15b
	jne	.L162
	subq	$2, %r15
	movq	%r15, %rax
	shrq	$63, %rax
	addq	%r15, %rax
	sarq	%rax
	cmpq	%rbp, %rax
	je	.L271
.L162:
	movq	(%r14), %r12
	leaq	80(%rsp), %r15
	leaq	16(%r14), %rax
	movq	8(%r14), %r9
	movq	%r15, 64(%rsp)
	cmpq	%rax, %r12
	je	.L171
	movq	16(%r14), %rdx
	movq	%r12, 64(%rsp)
	movq	%rdx, 80(%rsp)
.L172:
	movq	%rax, (%r14)
	leaq	-1(%rbp), %rax
	movq	%rax, %rcx
	movq	$0, 8(%r14)
	shrq	$63, %rcx
	movb	$0, 16(%r14)
	addq	%rax, %rcx
	movq	%r9, 72(%rsp)
	sarq	%rcx
	movq	%rcx, %r14
	cmpq	%rbp, %r8
	jge	.L179
	movq	%r8, 16(%rsp)
	movq	%r13, %rcx
	movq	%r14, %r13
	movq	%r12, %r14
	movq	%r15, 24(%rsp)
	movq	%r9, %r15
	.p2align 4,,10
	.p2align 3
.L194:
	movq	%r13, %rbx
	movq	%r15, %rdx
	salq	$5, %rbx
	addq	%rcx, %rbx
	movq	8(%rbx), %r12
	movq	(%rbx), %r8
	cmpq	%r15, %r12
	cmovbe	%r12, %rdx
	testq	%rdx, %rdx
	je	.L180
	movq	%r8, %rdi
	movq	%r14, %rsi
	movq	%rcx, 8(%rsp)
	movq	%r8, (%rsp)
	call	memcmp@PLT
	movq	(%rsp), %r8
	movq	8(%rsp), %rcx
	testl	%eax, %eax
	je	.L180
.L181:
	testl	%eax, %eax
	js	.L183
.L182:
	movq	%rbp, %rbx
	movq	%r15, %r9
	movq	%r14, %r12
	movq	24(%rsp), %r15
	salq	$5, %rbx
	addq	%rcx, %rbx
	movq	(%rbx), %rax
	leaq	16(%rbx), %r10
	cmpq	%r10, %rax
	je	.L210
.L195:
	cmpq	%r15, %r12
	je	.L196
	movq	%r9, %xmm0
	movq	16(%rbx), %rdx
	movq	%r12, (%rbx)
	movhps	80(%rsp), %xmm0
	movups	%xmm0, 8(%rbx)
	testq	%rax, %rax
	je	.L208
	movq	%rax, 64(%rsp)
	movq	%rdx, 80(%rsp)
.L207:
	movq	$0, 72(%rsp)
	movb	$0, (%rax)
	movq	64(%rsp), %rdi
	cmpq	%r15, %rdi
	je	.L146
	movq	80(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L146:
	movq	104(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L272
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
.L183:
	.cfi_restore_state
	salq	$5, %rbp
	leaq	16(%rbx), %r14
	addq	%rcx, %rbp
	movq	0(%rbp), %rdi
	leaq	16(%rbp), %rax
	cmpq	%rax, %rdi
	je	.L273
	cmpq	%r14, %r8
	je	.L186
	movq	%r8, 0(%rbp)
	movq	16(%rbp), %rdx
	movq	%r12, 8(%rbp)
	movq	16(%rbx), %rax
	movq	%rax, 16(%rbp)
	testq	%rdi, %rdi
	je	.L221
	movq	%rdi, (%rbx)
	movq	%rdx, 16(%rbx)
.L189:
	leaq	-1(%r13), %rdx
	movq	$0, 8(%rbx)
	movq	%rdx, %rax
	movb	$0, (%rdi)
	shrq	$63, %rax
	addq	%rdx, %rax
	sarq	%rax
	cmpq	%r13, 16(%rsp)
	jge	.L274
	movq	%r13, %rbp
	movq	64(%rsp), %r14
	movq	72(%rsp), %r15
	movq	%rax, %r13
	jmp	.L194
	.p2align 4,,10
	.p2align 3
.L180:
	movq	%r12, %rdx
	movl	$2147483648, %eax
	subq	%r15, %rdx
	cmpq	%rax, %rdx
	jge	.L182
	movabsq	$-2147483649, %rax
	cmpq	%rax, %rdx
	jle	.L183
	movl	%edx, %eax
	testl	%edx, %edx
	je	.L182
	jmp	.L181
	.p2align 4,,10
	.p2align 3
.L186:
	cmpq	%rbp, %rbx
	je	.L220
	testq	%r12, %r12
	je	.L190
	cmpq	$1, %r12
	je	.L275
	movq	%r12, %rdx
	movq	%r8, %rsi
	movq	%rcx, (%rsp)
	call	memcpy@PLT
	movq	8(%rbx), %r12
	movq	0(%rbp), %rdi
	movq	(%rsp), %rcx
.L190:
	movq	%r12, 8(%rbp)
	movb	$0, (%rdi,%r12)
	movq	(%rbx), %rdi
	jmp	.L189
	.p2align 4,,10
	.p2align 3
.L273:
	cmpq	%r8, %r14
	je	.L186
	movq	%r8, 0(%rbp)
	movq	%r14, %rdi
	movq	%r12, 8(%rbp)
	movq	16(%rbx), %rax
	movq	%rax, 16(%rbp)
.L192:
	movq	%r14, (%rbx)
	jmp	.L189
	.p2align 4,,10
	.p2align 3
.L221:
	movq	%r14, %rdi
	jmp	.L192
	.p2align 4,,10
	.p2align 3
.L216:
	movq	%rdx, %rax
	jmp	.L158
	.p2align 4,,10
	.p2align 3
.L275:
	movzbl	(%r8), %eax
	movb	%al, (%rdi)
	movq	8(%rbx), %r12
	movq	0(%rbp), %rdi
	movq	%r12, 8(%rbp)
	movb	$0, (%rdi,%r12)
	movq	(%rbx), %rdi
	jmp	.L189
	.p2align 4,,10
	.p2align 3
.L270:
	movzbl	0(%r13), %edx
	movb	%dl, (%rax)
	movq	8(%rbx), %rbp
	movq	(%r12), %rax
	movq	%rbp, 8(%r12)
	movb	$0, (%rax,%rbp)
	movq	(%rbx), %rax
	jmp	.L155
	.p2align 4,,10
	.p2align 3
.L274:
	movq	(%rbx), %rax
	movq	%r14, %r10
	movq	24(%rsp), %r15
	movq	64(%rsp), %r12
	movq	72(%rsp), %r9
	cmpq	%r10, %rax
	jne	.L195
	.p2align 4,,10
	.p2align 3
.L210:
	cmpq	%r15, %r12
	je	.L276
	movq	%r9, %xmm0
	movq	%r12, (%rbx)
	movhps	80(%rsp), %xmm0
	movups	%xmm0, 8(%rbx)
.L208:
	movq	%r15, 64(%rsp)
	leaq	80(%rsp), %r15
	movq	%r15, %rax
	jmp	.L207
	.p2align 4,,10
	.p2align 3
.L271:
	leaq	1(%rbp,%rbp), %rbp
	movq	(%rbx), %rdi
	leaq	16(%rbx), %rax
	movq	%rbp, %r12
	salq	$5, %r12
	addq	%r13, %r12
	cmpq	%rax, %rdi
	movq	8(%r12), %rdx
	movq	(%r12), %rsi
	leaq	16(%r12), %rax
	je	.L277
	cmpq	%rsi, %rax
	je	.L164
	movq	%rsi, (%rbx)
	movq	16(%rbx), %rcx
	movq	%rdx, 8(%rbx)
	movq	16(%r12), %rdx
	movq	%rdx, 16(%rbx)
	testq	%rdi, %rdi
	je	.L219
	movq	%rdi, (%r12)
	movq	%rcx, 16(%r12)
.L167:
	movq	$0, 8(%r12)
	movq	%r12, %rbx
	movb	$0, (%rdi)
	jmp	.L162
	.p2align 4,,10
	.p2align 3
.L171:
	leaq	1(%r9), %rcx
	movq	%r15, %rdi
	movq	%rax, %rdx
	cmpl	$8, %ecx
	jnb	.L278
.L173:
	xorl	%esi, %esi
	testb	$4, %cl
	je	.L176
	movl	(%rdx), %esi
	movl	%esi, (%rdi)
	movl	$4, %esi
.L176:
	testb	$2, %cl
	je	.L177
	movzwl	(%rdx,%rsi), %r10d
	movw	%r10w, (%rdi,%rsi)
	addq	$2, %rsi
.L177:
	andl	$1, %ecx
	je	.L178
	movzbl	(%rdx,%rsi), %edx
	movb	%dl, (%rdi,%rsi)
.L178:
	movq	%r15, %r12
	jmp	.L172
.L276:
	movq	%r10, %rax
	.p2align 4,,10
	.p2align 3
.L196:
	testq	%r9, %r9
	je	.L199
	cmpq	$1, %r9
	je	.L279
	movl	%r9d, %edx
	cmpl	$8, %r9d
	jnb	.L201
	andl	$4, %r9d
	jne	.L280
	testl	%edx, %edx
	je	.L202
	movzbl	80(%rsp), %ecx
	movb	%cl, (%rax)
	testb	$2, %dl
	jne	.L281
.L202:
	movq	72(%rsp), %r9
.L199:
	movq	(%rbx), %rax
	movq	%r9, 8(%rbx)
	movb	$0, (%rax,%r9)
	movq	64(%rsp), %rax
	jmp	.L207
	.p2align 4,,10
	.p2align 3
.L220:
	movq	%r8, %rdi
	jmp	.L189
	.p2align 4,,10
	.p2align 3
.L215:
	movq	%r13, %rax
	jmp	.L155
	.p2align 4,,10
	.p2align 3
.L147:
	movq	%rsi, %rbx
	movq	%rsi, %rbp
	salq	$5, %rbx
	addq	%r13, %rbx
	jmp	.L160
.L213:
	movq	%rsi, %r13
	movq	%r9, %rbp
	movq	%rcx, %rbx
	movq	%r11, %r15
	jmp	.L150
.L278:
	movl	%ecx, %r10d
	xorl	%edx, %edx
	andl	$-8, %r10d
.L174:
	movl	%edx, %esi
	addl	$8, %edx
	movq	(%rax,%rsi), %rdi
	movq	%rdi, (%r15,%rsi)
	cmpl	%r10d, %edx
	jb	.L174
	leaq	(%r15,%rdx), %rdi
	addq	%rax, %rdx
	jmp	.L173
.L179:
	movq	(%rbx), %rax
	leaq	16(%rbx), %rdx
	cmpq	%rdx, %rax
	jne	.L195
	movq	%rax, %r10
	jmp	.L210
.L201:
	movq	80(%rsp), %rdx
	leaq	8(%rax), %rsi
	movq	%r15, %r8
	andq	$-8, %rsi
	movq	%rdx, (%rax)
	movl	%r9d, %edx
	movq	-8(%r15,%rdx), %rcx
	movq	%rcx, -8(%rax,%rdx)
	subq	%rsi, %rax
	movq	%rax, %rdx
	subq	%rax, %r8
	addl	%r9d, %edx
	andl	$-8, %edx
	cmpl	$8, %edx
	jb	.L202
	andl	$-8, %edx
	xorl	%eax, %eax
.L205:
	movl	%eax, %ecx
	addl	$8, %eax
	movq	(%r8,%rcx), %rdi
	movq	%rdi, (%rsi,%rcx)
	cmpl	%edx, %eax
	jb	.L205
	jmp	.L202
.L279:
	movzbl	80(%rsp), %edx
	movb	%dl, (%rax)
	movq	72(%rsp), %r9
	jmp	.L199
.L164:
	cmpq	%rbx, %r12
	je	.L218
	testq	%rdx, %rdx
	je	.L168
	cmpq	$1, %rdx
	je	.L282
	movq	%r8, (%rsp)
	call	memcpy@PLT
	movq	8(%r12), %rdx
	movq	(%rbx), %rdi
	movq	(%rsp), %r8
.L168:
	movq	%rdx, 8(%rbx)
	movb	$0, (%rdi,%rdx)
	movq	(%r12), %rdi
	jmp	.L167
.L277:
	cmpq	%rsi, %rax
	je	.L164
	movq	%rsi, (%rbx)
	movq	%rax, %rdi
	movq	%rdx, 8(%rbx)
	movq	16(%r12), %rdx
	movq	%rdx, 16(%rbx)
.L170:
	movq	%rdi, (%r12)
	jmp	.L167
.L219:
	movq	%rax, %rdi
	jmp	.L170
.L282:
	movzbl	(%rsi), %eax
	movb	%al, (%rdi)
	movq	8(%r12), %rdx
	movq	(%rbx), %rdi
	jmp	.L168
.L280:
	movl	80(%rsp), %ecx
	movl	%ecx, (%rax)
	movl	-4(%r15,%rdx), %ecx
	movl	%ecx, -4(%rax,%rdx)
	jmp	.L202
.L218:
	movq	%rsi, %rdi
	jmp	.L167
.L281:
	movzwl	-2(%r15,%rdx), %ecx
	movw	%cx, -2(%rax,%rdx)
	jmp	.L202
.L272:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE8466:
	.size	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_.isra.0, .-_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_.isra.0
	.section	.text._ZNSt10filesystem6existsERKNS_7__cxx114pathE,"axG",@progbits,_ZNSt10filesystem6existsERKNS_7__cxx114pathE,comdat
	.p2align 4
	.weak	_ZNSt10filesystem6existsERKNS_7__cxx114pathE
	.type	_ZNSt10filesystem6existsERKNS_7__cxx114pathE, @function
_ZNSt10filesystem6existsERKNS_7__cxx114pathE:
.LFB5857:
	.cfi_startproc
	endbr64
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	call	_ZNSt10filesystem6statusERKNS_7__cxx114pathE@PLT
	addl	$1, %eax
	cmpb	$1, %al
	seta	%al
	addq	$8, %rsp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE5857:
	.size	_ZNSt10filesystem6existsERKNS_7__cxx114pathE, .-_ZNSt10filesystem6existsERKNS_7__cxx114pathE
	.section	.text._ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv,"axG",@progbits,_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
	.type	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv, @function
_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv:
.LFB6419:
	.cfi_startproc
	endbr64
	subq	$24, %rsp
	.cfi_def_cfa_offset 32
	movq	(%rdi), %rax
	leaq	_ZNSt15_Sp_counted_ptrIDnLN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv(%rip), %rdx
	movq	16(%rax), %rax
	cmpq	%rdx, %rax
	jne	.L292
.L286:
	cmpb	$0, __libc_single_threaded(%rip)
	je	.L287
	movl	12(%rdi), %eax
	leal	-1(%rax), %edx
	movl	%edx, 12(%rdi)
.L288:
	cmpl	$1, %eax
	je	.L293
	addq	$24, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L293:
	.cfi_restore_state
	movq	(%rdi), %rax
	leaq	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv(%rip), %rcx
	movq	24(%rax), %rdx
	cmpq	%rcx, %rdx
	jne	.L290
	movq	8(%rax), %rax
	addq	$24, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	jmp	*%rax
	.p2align 4,,10
	.p2align 3
.L287:
	.cfi_restore_state
	movl	$-1, %eax
	lock xaddl	%eax, 12(%rdi)
	jmp	.L288
	.p2align 4,,10
	.p2align 3
.L292:
	movq	%rdi, 8(%rsp)
	call	*%rax
	movq	8(%rsp), %rdi
	jmp	.L286
	.p2align 4,,10
	.p2align 3
.L290:
	addq	$24, %rsp
	.cfi_def_cfa_offset 8
	jmp	*%rdx
	.cfi_endproc
.LFE6419:
	.size	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv, .-_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
	.section	.text._ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_releaseEv,"axG",@progbits,_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_releaseEv,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_releaseEv
	.type	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_releaseEv, @function
_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_releaseEv:
.LFB3807:
	.cfi_startproc
	endbr64
	movabsq	$4294967297, %rax
	movq	8(%rdi), %rdx
	cmpq	%rax, %rdx
	je	.L307
	cmpb	$0, __libc_single_threaded(%rip)
	je	.L298
	movl	8(%rdi), %eax
	leal	-1(%rax), %edx
	movl	%edx, 8(%rdi)
.L299:
	cmpl	$1, %eax
	je	.L308
	ret
	.p2align 4,,10
	.p2align 3
.L298:
	leaq	8(%rdi), %rcx
	movl	$-1, %eax
	lock xaddl	%eax, (%rcx)
	jmp	.L299
	.p2align 4,,10
	.p2align 3
.L307:
	movq	(%rdi), %rax
	leaq	_ZNSt15_Sp_counted_ptrIDnLN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv(%rip), %rcx
	movq	$0, 8(%rdi)
	movq	16(%rax), %rdx
	cmpq	%rcx, %rdx
	jne	.L309
	movq	24(%rax), %rdx
	leaq	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv(%rip), %rcx
	cmpq	%rcx, %rdx
	jne	.L304
	jmp	*8(%rax)
	.p2align 4,,10
	.p2align 3
.L308:
	jmp	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE24_M_release_last_use_coldEv
	.p2align 4,,10
	.p2align 3
.L309:
	subq	$24, %rsp
	.cfi_def_cfa_offset 32
	movq	%rdi, 8(%rsp)
	call	*%rdx
	movq	8(%rsp), %rdi
	leaq	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv(%rip), %rcx
	movq	(%rdi), %rax
	movq	24(%rax), %rdx
	cmpq	%rcx, %rdx
	jne	.L297
	movq	8(%rax), %rax
	addq	$24, %rsp
	.cfi_def_cfa_offset 8
	jmp	*%rax
	.p2align 4,,10
	.p2align 3
.L304:
	jmp	*%rdx
.L297:
	.cfi_def_cfa_offset 32
	addq	$24, %rsp
	.cfi_def_cfa_offset 8
	jmp	*%rdx
	.cfi_endproc
.LFE3807:
	.size	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_releaseEv, .-_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_releaseEv
	.section	.text._ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED2Ev,"axG",@progbits,_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED2Ev
	.type	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED2Ev, @function
_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED2Ev:
.LFB6555:
	.cfi_startproc
	endbr64
	movq	(%rdi), %rsi
	testq	%rsi, %rsi
	je	.L310
	jmp	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE@PLT
	.p2align 4,,10
	.p2align 3
.L310:
	ret
	.cfi_endproc
.LFE6555:
	.size	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED2Ev, .-_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED2Ev
	.weak	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	.set	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev,_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED2Ev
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
.LFB6576:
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
	subq	$8, %rsp
	.cfi_def_cfa_offset 48
	movq	%r13, (%rdi)
	testq	%rsi, %rsi
	je	.L323
	movq	%rdi, %rbp
	movq	%rsi, %rdi
	movq	%rsi, %r12
	call	strlen@PLT
	movq	%rax, %rbx
	cmpq	$15, %rax
	ja	.L324
	cmpq	$1, %rax
	je	.L325
	testq	%rax, %rax
	jne	.L315
.L317:
	movq	%rbx, 8(%rbp)
	movb	$0, 0(%r13,%rbx)
	addq	$8, %rsp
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
.L325:
	.cfi_restore_state
	movzbl	(%r12), %eax
	movb	%al, 16(%rbp)
	jmp	.L317
	.p2align 4,,10
	.p2align 3
.L324:
	leaq	1(%rax), %rdi
	call	_Znwm@PLT
	movq	%rbx, 16(%rbp)
	movq	%rax, 0(%rbp)
	movq	%rax, %r13
.L315:
	movq	%r13, %rdi
	movq	%rbx, %rdx
	movq	%r12, %rsi
	call	memcpy@PLT
	movq	0(%rbp), %r13
	jmp	.L317
.L323:
	leaq	.LC0(%rip), %rdi
	call	_ZSt19__throw_logic_errorPKc@PLT
	.cfi_endproc
.LFE6576:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_, .-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_
	.set	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_,"axG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_, @function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_:
.LFB6585:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	subq	$40, %rsp
	.cfi_def_cfa_offset 64
	movq	%fs:40, %rcx
	movq	%rcx, 24(%rsp)
	xorl	%ecx, %ecx
	cmpq	%rsi, %rdi
	je	.L326
	movq	%rsi, %rdx
	movq	(%rdi), %rsi
	movq	%rdi, %rax
	leaq	16(%rdi), %rdi
	movq	(%rdx), %rcx
	cmpq	%rsi, %rdi
	je	.L434
	leaq	16(%rdx), %r9
	movq	16(%rax), %r8
	cmpq	%r9, %rcx
	je	.L435
	movq	%rcx, (%rax)
	movq	16(%rdx), %rcx
	movq	%rsi, (%rdx)
	movq	%rcx, 16(%rax)
	movq	8(%rdx), %r10
.L381:
	movq	%r8, 16(%rdx)
	movq	8(%rax), %rcx
	movq	%r10, %r9
.L341:
	movq	%r9, 8(%rax)
	movq	%rcx, 8(%rdx)
.L326:
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L436
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L434:
	.cfi_restore_state
	leaq	16(%rdx), %r11
	movq	8(%rax), %r8
	cmpq	%rcx, %r11
	je	.L437
	leaq	1(%r8), %rsi
	movq	16(%rdx), %rbp
	cmpl	$8, %esi
	jnb	.L335
	testb	$4, %sil
	jne	.L438
	testl	%esi, %esi
	je	.L336
	movzbl	16(%rax), %r8d
	movb	%r8b, 16(%rdx)
	testb	$2, %sil
	je	.L430
	movl	%esi, %esi
	movzwl	-2(%rdi,%rsi), %edi
	movw	%di, -2(%r11,%rsi)
	movq	8(%rax), %r8
	.p2align 4,,10
	.p2align 3
.L336:
	movq	%rcx, (%rax)
	movq	%r8, %rcx
	movq	%r11, (%rdx)
	movq	%rbp, 16(%rax)
	movq	8(%rdx), %r9
	jmp	.L341
	.p2align 4,,10
	.p2align 3
.L435:
	movq	8(%rdx), %r10
	leaq	1(%r10), %r9
	cmpl	$8, %r9d
	jnb	.L375
	testb	$4, %r9b
	jne	.L439
	testl	%r9d, %r9d
	je	.L376
	movzbl	(%rcx), %r10d
	movb	%r10b, 16(%rax)
	testb	$2, %r9b
	je	.L433
	movl	%r9d, %r9d
	movzwl	-2(%rcx,%r9), %ecx
	movw	%cx, -2(%rdi,%r9)
	movq	8(%rdx), %r10
	.p2align 4,,10
	.p2align 3
.L376:
	movq	%rsi, (%rdx)
	movq	%rdi, (%rax)
	jmp	.L381
	.p2align 4,,10
	.p2align 3
.L375:
	movq	(%rcx), %r10
	leaq	24(%rax), %rbx
	andq	$-8, %rbx
	movq	%r10, 16(%rax)
	movl	%r9d, %r10d
	movq	-8(%rcx,%r10), %r11
	movq	%r11, -8(%rdi,%r10)
	movq	%rdi, %r10
	subq	%rbx, %r10
	addl	%r10d, %r9d
	subq	%r10, %rcx
	andl	$-8, %r9d
	cmpl	$8, %r9d
	jb	.L433
	andl	$-8, %r9d
	xorl	%r10d, %r10d
.L379:
	movl	%r10d, %r11d
	addl	$8, %r10d
	movq	(%rcx,%r11), %rbp
	movq	%rbp, (%rbx,%r11)
	cmpl	%r9d, %r10d
	jb	.L379
.L433:
	movq	8(%rdx), %r10
	jmp	.L376
	.p2align 4,,10
	.p2align 3
.L335:
	movq	16(%rax), %r8
	leaq	24(%rdx), %r10
	andq	$-8, %r10
	movq	%r8, 16(%rdx)
	movl	%esi, %r8d
	movq	-8(%rdi,%r8), %r9
	movq	%r9, -8(%r11,%r8)
	movq	%r11, %r8
	subq	%r10, %r8
	addl	%r8d, %esi
	subq	%r8, %rdi
	andl	$-8, %esi
	cmpl	$8, %esi
	jb	.L430
	andl	$-8, %esi
	xorl	%r8d, %r8d
.L339:
	movl	%r8d, %r9d
	addl	$8, %r8d
	movq	(%rdi,%r9), %rbx
	movq	%rbx, (%r10,%r9)
	cmpl	%esi, %r8d
	jb	.L339
.L430:
	movq	8(%rax), %r8
	jmp	.L336
	.p2align 4,,10
	.p2align 3
.L437:
	movq	8(%rdx), %r9
	movq	%r9, %r10
	testq	%r8, %r8
	je	.L440
	leaq	1(%r8), %r9
	testq	%r10, %r10
	jne	.L441
	cmpl	$8, %r9d
	jnb	.L369
	testb	$4, %r9b
	jne	.L442
	testl	%r9d, %r9d
	je	.L370
	movzbl	16(%rax), %ecx
	movb	%cl, 16(%rdx)
	testb	$2, %r9b
	jne	.L425
.L432:
	movq	(%rax), %rsi
	movq	8(%rax), %r8
.L370:
	movq	%r8, 8(%rdx)
	movq	$0, 8(%rax)
	movb	$0, (%rsi)
	jmp	.L326
	.p2align 4,,10
	.p2align 3
.L440:
	testq	%r9, %r9
	je	.L443
	leaq	1(%r9), %rsi
	cmpl	$8, %esi
	jnb	.L363
	testb	$4, %sil
	jne	.L444
	testl	%esi, %esi
	je	.L364
	movzbl	16(%rdx), %r8d
	movb	%r8b, 16(%rax)
	testb	$2, %sil
	jne	.L423
.L431:
	movq	(%rdx), %rcx
	movq	8(%rdx), %r10
.L364:
	movq	%r10, 8(%rax)
	movq	$0, 8(%rdx)
	movb	$0, (%rcx)
	jmp	.L326
.L439:
	movl	(%rcx), %r10d
	movl	%r9d, %r9d
	movl	%r10d, 16(%rax)
	movl	-4(%rcx,%r9), %ecx
	movl	%ecx, -4(%rdi,%r9)
	movq	8(%rdx), %r10
	jmp	.L376
.L438:
	movl	16(%rax), %r8d
	movl	%esi, %esi
	movl	%r8d, 16(%rdx)
	movl	-4(%rdi,%rsi), %edi
	movl	%edi, -4(%r11,%rsi)
	movq	8(%rax), %r8
	jmp	.L336
.L443:
	xorl	%ecx, %ecx
	jmp	.L341
.L441:
	movq	%rsp, %r8
	addq	$1, %r10
	movq	%rcx, %rdi
	movq	%r8, %rbx
	cmpl	$8, %r10d
	jnb	.L445
.L345:
	xorl	%r11d, %r11d
	testb	$4, %r10b
	je	.L348
	movl	(%rdi), %r11d
	movl	%r11d, (%rbx)
	movl	$4, %r11d
.L348:
	testb	$2, %r10b
	je	.L349
	movzwl	(%rdi,%r11), %ebp
	movw	%bp, (%rbx,%r11)
	addq	$2, %r11
.L349:
	testb	$1, %r10b
	je	.L350
	movzbl	(%rdi,%r11), %edi
	movb	%dil, (%rbx,%r11)
.L350:
	cmpl	$8, %r9d
	jnb	.L351
	testb	$4, %r9b
	jne	.L446
	testl	%r9d, %r9d
	je	.L352
	movzbl	(%rsi), %edi
	movb	%dil, (%rcx)
	testb	$2, %r9b
	jne	.L447
.L352:
	cmpl	$8, %r10d
	jnb	.L357
	testb	$4, %r10b
	jne	.L448
	testl	%r10d, %r10d
	je	.L358
	movzbl	(%rsp), %ecx
	movb	%cl, (%rsi)
	testb	$2, %r10b
	jne	.L449
.L358:
	movq	8(%rdx), %r9
	movq	8(%rax), %rcx
	jmp	.L341
.L363:
	movq	16(%rdx), %rcx
	movq	%rcx, 16(%rax)
	movl	%esi, %ecx
	movq	-8(%r11,%rcx), %r8
	movq	%r8, -8(%rdi,%rcx)
	leaq	24(%rax), %r8
	andq	$-8, %r8
	subq	%r8, %rdi
	addl	%edi, %esi
	subq	%rdi, %r11
	andl	$-8, %esi
	cmpl	$8, %esi
	jb	.L431
	andl	$-8, %esi
	xorl	%ecx, %ecx
.L367:
	movl	%ecx, %edi
	addl	$8, %ecx
	movq	(%r11,%rdi), %r9
	movq	%r9, (%r8,%rdi)
	cmpl	%esi, %ecx
	jb	.L367
	jmp	.L431
.L351:
	movq	(%rsi), %rdi
	movq	%rsi, %rbp
	movq	%rdi, (%rcx)
	movl	%r9d, %edi
	movq	-8(%rsi,%rdi), %r11
	movq	%r11, -8(%rcx,%rdi)
	leaq	8(%rcx), %r11
	movq	%rcx, %rdi
	andq	$-8, %r11
	subq	%r11, %rdi
	subq	%rdi, %rbp
	addl	%r9d, %edi
	andl	$-8, %edi
	cmpl	$8, %edi
	jb	.L352
	andl	$-8, %edi
	xorl	%ecx, %ecx
.L355:
	movl	%ecx, %r9d
	addl	$8, %ecx
	movq	0(%rbp,%r9), %rbx
	movq	%rbx, (%r11,%r9)
	cmpl	%edi, %ecx
	jb	.L355
	jmp	.L352
.L445:
	movl	%r10d, %ebp
	xorl	%edi, %edi
	andl	$-8, %ebp
.L346:
	movl	%edi, %r11d
	addl	$8, %edi
	movq	(%rcx,%r11), %rbx
	movq	%rbx, (%r8,%r11)
	cmpl	%ebp, %edi
	jb	.L346
	leaq	(%r8,%rdi), %rbx
	addq	%rcx, %rdi
	jmp	.L345
.L369:
	movq	16(%rax), %rcx
	leaq	24(%rdx), %r10
	andq	$-8, %r10
	movq	%rcx, 16(%rdx)
	movl	%r9d, %ecx
	movq	-8(%rdi,%rcx), %rsi
	movq	%rsi, -8(%r11,%rcx)
	subq	%r10, %r11
	leal	(%r9,%r11), %ecx
	subq	%r11, %rdi
	andl	$-8, %ecx
	cmpl	$8, %ecx
	jb	.L432
	andl	$-8, %ecx
	xorl	%esi, %esi
.L373:
	movl	%esi, %r8d
	addl	$8, %esi
	movq	(%rdi,%r8), %r9
	movq	%r9, (%r10,%r8)
	cmpl	%ecx, %esi
	jb	.L373
	jmp	.L432
.L357:
	movq	(%rsp), %rcx
	movq	%rcx, (%rsi)
	movl	%r10d, %ecx
	movq	-8(%r8,%rcx), %rdi
	movq	%rdi, -8(%rsi,%rcx)
	leaq	8(%rsi), %rdi
	andq	$-8, %rdi
	subq	%rdi, %rsi
	addl	%esi, %r10d
	subq	%rsi, %r8
	andl	$-8, %r10d
	cmpl	$8, %r10d
	jb	.L358
	andl	$-8, %r10d
	xorl	%ecx, %ecx
.L361:
	movl	%ecx, %esi
	addl	$8, %ecx
	movq	(%r8,%rsi), %r9
	movq	%r9, (%rdi,%rsi)
	cmpl	%r10d, %ecx
	jb	.L361
	jmp	.L358
.L436:
	call	__stack_chk_fail@PLT
.L448:
	movl	(%rsp), %ecx
	movl	%r10d, %r10d
	movl	%ecx, (%rsi)
	movl	-4(%r8,%r10), %ecx
	movl	%ecx, -4(%rsi,%r10)
	jmp	.L358
.L442:
	movl	16(%rax), %ecx
	movl	%ecx, 16(%rdx)
	movl	%r9d, %ecx
	movl	-4(%rsi,%rcx), %esi
	movl	%esi, -4(%r11,%rcx)
	movq	(%rax), %rsi
	movq	8(%rax), %r8
	jmp	.L370
.L444:
	movl	16(%rdx), %r8d
	movl	%esi, %esi
	movl	%r8d, 16(%rax)
	movl	-4(%rcx,%rsi), %ecx
	movl	%ecx, -4(%rdi,%rsi)
	movq	(%rdx), %rcx
	movq	8(%rdx), %r10
	jmp	.L364
.L446:
	movl	(%rsi), %edi
	movl	%r9d, %r9d
	movl	%edi, (%rcx)
	movl	-4(%rsi,%r9), %edi
	movl	%edi, -4(%rcx,%r9)
	jmp	.L352
.L447:
	movl	%r9d, %r9d
	movzwl	-2(%rsi,%r9), %edi
	movw	%di, -2(%rcx,%r9)
	jmp	.L352
.L449:
	movl	%r10d, %r10d
	movzwl	-2(%r8,%r10), %ecx
	movw	%cx, -2(%rsi,%r10)
	jmp	.L358
.L425:
	movl	%r9d, %ecx
	movzwl	-2(%rsi,%rcx), %esi
	movw	%si, -2(%r11,%rcx)
	movq	(%rax), %rsi
	movq	8(%rax), %r8
	jmp	.L370
.L423:
	movl	%esi, %esi
	movzwl	-2(%rcx,%rsi), %ecx
	movw	%cx, -2(%rdi,%rsi)
	movq	(%rdx), %rcx
	movq	8(%rdx), %r10
	jmp	.L364
	.cfi_endproc
.LFE6585:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_, .-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_
	.text
	.p2align 4
	.type	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_.isra.0, @function
_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_.isra.0:
.LFB8473:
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
	subq	$152, %rsp
	.cfi_def_cfa_offset 208
	movq	%fs:40, %rax
	movq	%rax, 136(%rsp)
	movq	%rsi, %rax
	subq	%rdi, %rax
	cmpq	$512, %rax
	jle	.L450
	movq	%rdi, %rbx
	movq	%rdx, %rcx
	testq	%rdx, %rdx
	je	.L630
	leaq	32(%rbx), %rdi
	movq	%rbx, 24(%rsp)
	movq	%rsi, %r15
	movq	%rcx, %rbp
	movq	%rdi, 48(%rsp)
	movl	$2147483648, %r13d
.L453:
	movq	24(%rsp), %rcx
	sarq	$6, %rax
	subq	$1, %rbp
	salq	$5, %rax
	leaq	(%rcx,%rax), %rbx
	movq	40(%rcx), %r14
	movq	32(%rcx), %rdi
	leaq	-32(%r15), %rax
	movq	8(%rbx), %r12
	movq	(%rbx), %rsi
	movq	%rax, 32(%rsp)
	movq	%rdi, 8(%rsp)
	cmpq	%r12, %r14
	movq	%r12, %rdx
	movq	%rsi, 16(%rsp)
	cmovbe	%r14, %rdx
	testq	%rdx, %rdx
	je	.L509
	call	memcmp@PLT
	testl	%eax, %eax
	je	.L509
.L510:
	testl	%eax, %eax
	js	.L512
.L511:
	movq	-24(%r15), %r10
	movq	-32(%r15), %rsi
	cmpq	%r10, %r14
	movq	%r10, %rdx
	cmovbe	%r14, %rdx
	testq	%rdx, %rdx
	je	.L522
	movq	8(%rsp), %rdi
	movq	%r10, 56(%rsp)
	movq	%rsi, 40(%rsp)
	call	memcmp@PLT
	movq	40(%rsp), %rsi
	movq	56(%rsp), %r10
	testl	%eax, %eax
	je	.L522
.L523:
	testl	%eax, %eax
	js	.L525
.L524:
	cmpq	%r10, %r12
	movq	%r10, %rdx
	cmovbe	%r12, %rdx
	testq	%rdx, %rdx
	je	.L526
.L634:
	movq	16(%rsp), %rdi
	movq	%r10, 8(%rsp)
	call	memcmp@PLT
	movq	8(%rsp), %r10
	testl	%eax, %eax
	je	.L526
.L527:
	testl	%eax, %eax
	js	.L529
.L528:
	movq	24(%rsp), %rdi
	movq	%rbx, %rsi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_
	jmp	.L517
.L513:
	movq	%r12, %r8
	subq	%r10, %r8
	cmpq	%r13, %r8
	jge	.L515
	movabsq	$-2147483649, %rax
	cmpq	%rax, %r8
	jle	.L528
	movl	%r8d, %eax
	testl	%r8d, %r8d
	jne	.L514
.L515:
	cmpq	%r10, %r14
	movq	%r10, %rdx
	cmovbe	%r14, %rdx
	testq	%rdx, %rdx
	je	.L518
	movq	8(%rsp), %rdi
	movq	%r10, 16(%rsp)
	call	memcmp@PLT
	movq	16(%rsp), %r10
	testl	%eax, %eax
	jne	.L519
.L518:
	movq	%r14, %r9
	subq	%r10, %r9
	cmpq	$2147483647, %r9
	jg	.L525
	cmpq	$-2147483648, %r9
	jl	.L529
	movl	%r9d, %eax
	testl	%r9d, %r9d
	jne	.L519
.L525:
	movq	48(%rsp), %rsi
	movq	24(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_
.L517:
	movq	48(%rsp), %r8
	movq	%r15, 32(%rsp)
	movq	%r15, 8(%rsp)
	movq	%rbp, 40(%rsp)
	movq	%r8, %rcx
	jmp	.L542
	.p2align 4,,10
	.p2align 3
.L632:
	movq	16(%rsp), %rdi
	call	memcmp@PLT
	testl	%eax, %eax
	je	.L536
.L537:
	testl	%eax, %eax
	js	.L539
.L538:
	cmpq	%rbp, %r15
	jnb	.L631
	.p2align 4,,10
	.p2align 3
.L540:
	movq	%rbp, %rsi
	movq	%r15, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_
	leaq	32(%r15), %rcx
.L542:
	movq	24(%rsp), %rax
	movq	%rcx, %r15
	movq	(%rax), %r14
	movq	8(%rax), %r12
	.p2align 4,,10
	.p2align 3
.L530:
	movq	8(%r15), %rbp
	movq	%r12, %rdx
	movq	%r15, %rbx
	cmpq	%r12, %rbp
	cmovbe	%rbp, %rdx
	testq	%rdx, %rdx
	je	.L531
	movq	(%r15), %rdi
	movq	%r14, %rsi
	call	memcmp@PLT
	testl	%eax, %eax
	je	.L531
.L532:
	testl	%eax, %eax
	js	.L534
.L533:
	movq	8(%rsp), %rbp
	movq	%r14, 16(%rsp)
	subq	$32, %rbp
	.p2align 4,,10
	.p2align 3
.L535:
	movq	8(%rbp), %r14
	movq	0(%rbp), %rsi
	movq	%rbp, 8(%rsp)
	cmpq	%r14, %r12
	movq	%r14, %rdx
	cmovbe	%r12, %rdx
	testq	%rdx, %rdx
	jne	.L632
.L536:
	movq	%r12, %rdx
	subq	%r14, %rdx
	cmpq	%r13, %rdx
	jge	.L538
	movabsq	$-2147483649, %rax
	cmpq	%rax, %rdx
	jle	.L539
	movl	%edx, %eax
	testl	%edx, %edx
	jne	.L537
	cmpq	%rbp, %r15
	jb	.L540
.L631:
	movq	%r15, %rcx
	movq	40(%rsp), %rbp
	movq	32(%rsp), %r15
	movq	%rcx, %rdi
	movq	%rcx, 8(%rsp)
	movq	%rbp, %rdx
	movq	%r15, %rsi
	call	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_.isra.0
	movq	8(%rsp), %rcx
	movq	24(%rsp), %rdi
	movq	%rcx, %rax
	subq	%rdi, %rax
	cmpq	$512, %rax
	jle	.L450
	testq	%rbp, %rbp
	je	.L633
	movq	%rcx, %r15
	jmp	.L453
.L519:
	testl	%eax, %eax
	jns	.L525
.L529:
	movq	32(%rsp), %rsi
	movq	24(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_
	jmp	.L517
	.p2align 4,,10
	.p2align 3
.L534:
	addq	$32, %r15
	jmp	.L530
	.p2align 4,,10
	.p2align 3
.L539:
	subq	$32, %rbp
	jmp	.L535
	.p2align 4,,10
	.p2align 3
.L531:
	subq	%r12, %rbp
	cmpq	%r13, %rbp
	jge	.L533
	movabsq	$-2147483649, %rax
	cmpq	%rax, %rbp
	jle	.L534
	movl	%ebp, %eax
	testl	%ebp, %ebp
	je	.L533
	jmp	.L532
.L509:
	movq	%r14, %rdx
	subq	%r12, %rdx
	cmpq	%r13, %rdx
	jge	.L511
	movabsq	$-2147483649, %rax
	cmpq	%rax, %rdx
	jle	.L512
	movl	%edx, %eax
	testl	%edx, %edx
	je	.L511
	jmp	.L510
	.p2align 4,,10
	.p2align 3
.L512:
	movq	-24(%r15), %r10
	movq	-32(%r15), %rsi
	cmpq	%r10, %r12
	movq	%r10, %rdx
	cmovbe	%r12, %rdx
	testq	%rdx, %rdx
	je	.L513
	movq	16(%rsp), %rdi
	movq	%r10, 56(%rsp)
	movq	%rsi, 40(%rsp)
	call	memcmp@PLT
	movq	40(%rsp), %rsi
	movq	56(%rsp), %r10
	testl	%eax, %eax
	je	.L513
.L514:
	testl	%eax, %eax
	jns	.L515
	movq	24(%rsp), %rdi
	movq	%rbx, %rsi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_
	jmp	.L517
.L522:
	movq	%r14, %r9
	subq	%r10, %r9
	cmpq	%r13, %r9
	jge	.L524
	movabsq	$-2147483649, %rax
	cmpq	%rax, %r9
	jle	.L525
	movl	%r9d, %eax
	testl	%r9d, %r9d
	jne	.L523
	cmpq	%r10, %r12
	movq	%r10, %rdx
	cmovbe	%r12, %rdx
	testq	%rdx, %rdx
	jne	.L634
.L526:
	movq	%r12, %r8
	subq	%r10, %r8
	cmpq	%r13, %r8
	jge	.L528
	movabsq	$-2147483649, %rax
	cmpq	%rax, %r8
	jle	.L529
	movl	%r8d, %eax
	testl	%r8d, %r8d
	jne	.L527
	movq	24(%rsp), %rdi
	movq	%rbx, %rsi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_
	jmp	.L517
.L450:
	movq	136(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L635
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
.L633:
	.cfi_restore_state
	movq	%rbx, 32(%rsp)
	movq	24(%rsp), %rbx
.L543:
	sarq	$5, %rax
	leaq	80(%rsp), %rbp
	leaq	112(%rsp), %r13
	leaq	-2(%rax), %r14
	movq	%rax, 16(%rsp)
	sarq	%r14
	movq	%r14, %rax
	salq	$5, %rax
	leaq	16(%rbx,%rax), %r15
	leaq	96(%rsp), %rax
	movq	%r15, %r12
	movq	%rax, 8(%rsp)
	movq	%rax, %r15
	jmp	.L476
.L454:
	movq	(%r12), %xmm1
	movdqa	%xmm0, %xmm2
	movq	%rdx, 64(%rsp)
	movq	%r12, -16(%r12)
	punpcklqdq	%xmm1, %xmm2
	movb	$0, (%r12)
	movq	$0, -8(%r12)
	movups	%xmm2, 72(%rsp)
	cmpq	%rbp, %rdx
	je	.L636
	movq	%rdx, 96(%rsp)
	movq	%xmm1, 112(%rsp)
.L463:
	movq	16(%rsp), %rdx
	movq	%rbx, %rdi
	movq	%r15, %rcx
	movq	%r14, %rsi
	movq	%rbp, 64(%rsp)
	movq	$0, 72(%rsp)
	movb	$0, 80(%rsp)
	movq	%xmm0, 104(%rsp)
	call	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_.isra.0
	movq	96(%rsp), %rdi
	cmpq	%r13, %rdi
	je	.L470
	movq	112(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L470:
	movq	64(%rsp), %rdi
	testq	%r14, %r14
	je	.L637
	subq	$1, %r14
	cmpq	%rbp, %rdi
	je	.L475
	movq	80(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L475:
	subq	$32, %r12
.L476:
	movq	-16(%r12), %rdx
	movq	-8(%r12), %xmm0
	cmpq	%r12, %rdx
	jne	.L454
	movq	%xmm0, %rax
	movq	%rbp, %rdi
	movq	%r12, %rdx
	leaq	1(%rax), %rcx
	movl	%ecx, %r8d
	cmpl	$8, %ecx
	jnb	.L638
.L455:
	xorl	%esi, %esi
	testb	$4, %r8b
	jne	.L639
	testb	$2, %r8b
	jne	.L640
.L459:
	andl	$1, %r8d
	jne	.L641
.L460:
	movb	$0, (%r12)
	movl	%ecx, %esi
	movq	%r13, %rdi
	movq	%rbp, %rdx
	movq	$0, -8(%r12)
	movq	%r13, 96(%rsp)
	cmpl	$8, %ecx
	jnb	.L642
.L464:
	xorl	%ecx, %ecx
	testb	$4, %sil
	jne	.L643
	testb	$2, %sil
	jne	.L644
.L468:
	andl	$1, %esi
	je	.L463
.L651:
	movzbl	(%rdx,%rcx), %edx
	movb	%dl, (%rdi,%rcx)
	jmp	.L463
.L636:
	movq	%xmm0, %rax
	movq	%r13, 96(%rsp)
	movq	%r13, %rdi
	movq	%rbp, %rdx
	leaq	1(%rax), %rcx
	movl	%ecx, %esi
	cmpl	$8, %ecx
	jb	.L464
.L642:
	andl	$-8, %ecx
	xorl	%edx, %edx
.L465:
	movl	%edx, %edi
	addl	$8, %edx
	movq	0(%rbp,%rdi), %r8
	movq	%r8, 0(%r13,%rdi)
	cmpl	%ecx, %edx
	jb	.L465
	leaq	0(%r13,%rdx), %rdi
	addq	%rbp, %rdx
	jmp	.L464
.L637:
	cmpq	%rbp, %rdi
	je	.L472
	movq	80(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L472:
	movq	32(%rsp), %rax
	leaq	16(%rbx), %r12
	movq	%rax, %rdx
	subq	$32, %rax
	subq	%rbx, %rdx
	movq	%rax, %r15
	cmpq	$32, %rdx
	jg	.L507
	jmp	.L450
	.p2align 4,,10
	.p2align 3
.L477:
	movq	%rcx, 64(%rsp)
	movq	16(%r15), %rcx
	movq	%rcx, 80(%rsp)
.L484:
	movq	8(%r15), %rcx
	movq	%rdx, (%r15)
	movq	%r12, %rsi
	movb	$0, 16(%r15)
	movq	%rcx, 72(%rsp)
	movq	(%rbx), %rcx
	movq	$0, 8(%r15)
	cmpq	%r12, %rcx
	je	.L645
	movq	8(%rbx), %rdx
	movq	%rcx, (%r15)
	movq	%rdx, 8(%r15)
	movq	16(%rbx), %rdx
	movq	%rdx, 16(%r15)
	movq	%r12, (%rbx)
.L487:
	movq	$0, 8(%rbx)
	movb	$0, (%rsi)
	movq	64(%rsp), %rdx
	movq	%r13, 96(%rsp)
	cmpq	%rbp, %rdx
	je	.L646
	movq	%rdx, 96(%rsp)
	movq	80(%rsp), %rdx
	movq	%rdx, 112(%rsp)
	movq	72(%rsp), %rdx
.L504:
	movq	%r15, %r14
	movq	%rdx, 104(%rsp)
	movq	8(%rsp), %rcx
	movq	%rbx, %rdi
	subq	%rbx, %r14
	xorl	%esi, %esi
	movq	%rbp, 64(%rsp)
	movq	%r14, %rdx
	movb	$0, 80(%rsp)
	movq	$0, 72(%rsp)
	sarq	$5, %rdx
	call	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_.isra.0
	movq	96(%rsp), %rdi
	cmpq	%r13, %rdi
	je	.L505
	movq	112(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L505:
	movq	64(%rsp), %rdi
	cmpq	%rbp, %rdi
	je	.L506
	movq	80(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L506:
	subq	$32, %r15
	cmpq	$32, %r14
	jle	.L450
.L507:
	movq	(%r15), %rcx
	leaq	16(%r15), %rdx
	movq	%rbp, 64(%rsp)
	cmpq	%rdx, %rcx
	jne	.L477
	movq	8(%r15), %rax
	movq	%rbp, %r8
	movq	%rdx, %rcx
	leaq	1(%rax), %rsi
	cmpl	$8, %esi
	jnb	.L647
.L478:
	xorl	%edi, %edi
	testb	$4, %sil
	je	.L481
	movl	(%rcx), %edi
	movl	%edi, (%r8)
	movl	$4, %edi
.L481:
	testb	$2, %sil
	je	.L482
	movzwl	(%rcx,%rdi), %r9d
	movw	%r9w, (%r8,%rdi)
	addq	$2, %rdi
.L482:
	andl	$1, %esi
	je	.L484
	movzbl	(%rcx,%rdi), %ecx
	movb	%cl, (%r8,%rdi)
	jmp	.L484
.L646:
	movq	72(%rsp), %rdx
	movq	%r13, %r8
	movq	%rbp, %rcx
	leaq	1(%rdx), %rdi
	cmpl	$8, %edi
	jnb	.L648
.L498:
	xorl	%esi, %esi
	testb	$4, %dil
	je	.L501
	movl	(%rcx), %esi
	movl	%esi, (%r8)
	movl	$4, %esi
.L501:
	testb	$2, %dil
	je	.L502
	movzwl	(%rcx,%rsi), %r9d
	movw	%r9w, (%r8,%rsi)
	addq	$2, %rsi
.L502:
	andl	$1, %edi
	je	.L504
	movzbl	(%rcx,%rsi), %ecx
	movb	%cl, (%r8,%rsi)
	jmp	.L504
.L645:
	movq	8(%rbx), %rcx
	movq	%rcx, %rdi
	cmpq	%rbx, %r15
	je	.L487
	testq	%rcx, %rcx
	je	.L488
	cmpq	$1, %rcx
	je	.L649
	movl	%ecx, %ecx
	cmpl	$8, %edi
	jb	.L650
	movq	(%r12), %rcx
	movq	%r12, %r8
	movq	%rcx, (%rdx)
	movl	%edi, %ecx
	movq	-8(%r12,%rcx), %rsi
	movq	%rsi, -8(%rdx,%rcx)
	leaq	8(%rdx), %rsi
	andq	$-8, %rsi
	subq	%rsi, %rdx
	leal	(%rdi,%rdx), %ecx
	subq	%rdx, %r8
	andl	$-8, %ecx
	cmpl	$8, %ecx
	jb	.L626
	andl	$-8, %ecx
	xorl	%edx, %edx
.L494:
	movl	%edx, %edi
	addl	$8, %edx
	movq	(%r8,%rdi), %r9
	movq	%r9, (%rsi,%rdi)
	cmpl	%ecx, %edx
	jb	.L494
.L626:
	movq	8(%rbx), %rdi
.L491:
	movq	%rdi, %rcx
.L488:
	movq	(%r15), %rdx
	movq	%rcx, 8(%r15)
	movb	$0, (%rdx,%rcx)
	movq	(%rbx), %rsi
	jmp	.L487
.L648:
	movl	%edi, %r9d
	xorl	%ecx, %ecx
	andl	$-8, %r9d
.L499:
	movl	%ecx, %esi
	addl	$8, %ecx
	movq	0(%rbp,%rsi), %r8
	movq	%r8, 0(%r13,%rsi)
	cmpl	%r9d, %ecx
	jb	.L499
	leaq	0(%r13,%rcx), %r8
	addq	%rbp, %rcx
	jmp	.L498
.L647:
	movl	%esi, %r9d
	xorl	%ecx, %ecx
	andl	$-8, %r9d
.L479:
	movl	%ecx, %edi
	addl	$8, %ecx
	movq	(%rdx,%rdi), %r8
	movq	%r8, 0(%rbp,%rdi)
	cmpl	%r9d, %ecx
	jb	.L479
	leaq	0(%rbp,%rcx), %r8
	addq	%rdx, %rcx
	jmp	.L478
.L644:
	movzwl	(%rdx,%rcx), %r8d
	movw	%r8w, (%rdi,%rcx)
	addq	$2, %rcx
	andl	$1, %esi
	je	.L463
	jmp	.L651
.L643:
	movl	(%rdx), %ecx
	movl	%ecx, (%rdi)
	movl	$4, %ecx
	testb	$2, %sil
	je	.L468
	jmp	.L644
.L641:
	movzbl	(%rdx,%rsi), %edx
	movb	%dl, (%rdi,%rsi)
	jmp	.L460
.L640:
	movzwl	(%rdx,%rsi), %r9d
	movw	%r9w, (%rdi,%rsi)
	addq	$2, %rsi
	andl	$1, %r8d
	je	.L460
	jmp	.L641
.L639:
	movl	(%rdx), %esi
	movl	%esi, (%rdi)
	movl	$4, %esi
	testb	$2, %r8b
	je	.L459
	jmp	.L640
.L650:
	testb	$4, %dil
	jne	.L652
	testl	%ecx, %ecx
	je	.L491
	movzbl	(%r12), %esi
	movb	%sil, (%rdx)
	testb	$2, %cl
	je	.L626
	movzwl	-2(%r12,%rcx), %esi
	movw	%si, -2(%rdx,%rcx)
	movq	8(%rbx), %rdi
	jmp	.L491
	.p2align 4,,10
	.p2align 3
.L638:
	movl	%ecx, %edi
	xorl	%edx, %edx
	andl	$-8, %edi
.L456:
	movl	%edx, %esi
	addl	$8, %edx
	movq	(%r12,%rsi), %r9
	movq	%r9, 0(%rbp,%rsi)
	cmpl	%edi, %edx
	jb	.L456
	leaq	0(%rbp,%rdx), %rdi
	addq	%r12, %rdx
	jmp	.L455
.L649:
	movzbl	16(%rbx), %edx
	movb	%dl, 16(%r15)
	movq	(%r15), %rdx
	movq	8(%rbx), %rcx
	movq	%rcx, 8(%r15)
	movb	$0, (%rdx,%rcx)
	movq	(%rbx), %rsi
	jmp	.L487
.L630:
	movq	%rsi, 32(%rsp)
	jmp	.L543
.L652:
	movl	(%r12), %esi
	movl	%esi, (%rdx)
	movl	-4(%r12,%rcx), %esi
	movl	%esi, -4(%rdx,%rcx)
	movq	8(%rbx), %rdi
	jmp	.L491
.L635:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE8473:
	.size	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_.isra.0, .-_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_.isra.0
	.section	.text.unlikely,"ax",@progbits
.LCOLDB1:
	.text
.LHOTB1:
	.p2align 4
	.type	_ZL3putRKNSt10filesystem7__cxx114pathENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE, @function
_ZL3putRKNSt10filesystem7__cxx114pathENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
.LFB5996:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA5996
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movl	$16, %edx
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	movq	%rsi, %rbx
	subq	$536, %rsp
	.cfi_def_cfa_offset 560
	movq	(%rdi), %rsi
	movq	%fs:40, %rax
	movq	%rax, 520(%rsp)
	xorl	%eax, %eax
	movq	%rsp, %rbp
	movq	%rbp, %rdi
.LEHB0:
	call	_ZNSt14basic_ofstreamIcSt11char_traitsIcEEC1EPKcSt13_Ios_Openmode@PLT
.LEHE0:
	movq	8(%rbx), %rdx
	movq	(%rbx), %rsi
	movq	%rbp, %rdi
.LEHB1:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
.LEHE1:
	movq	%rbp, %rdi
	call	_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev@PLT
	movq	520(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L660
	addq	$536, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
.L660:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
.L657:
	endbr64
	movq	%rax, %rbx
	jmp	.L654
	.globl	__gxx_personality_v0
	.section	.gcc_except_table,"a",@progbits
.LLSDA5996:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE5996-.LLSDACSB5996
.LLSDACSB5996:
	.uleb128 .LEHB0-.LFB5996
	.uleb128 .LEHE0-.LEHB0
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB1-.LFB5996
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L657-.LFB5996
	.uleb128 0
.LLSDACSE5996:
	.text
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDAC5996
	.type	_ZL3putRKNSt10filesystem7__cxx114pathENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE.cold, @function
_ZL3putRKNSt10filesystem7__cxx114pathENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE.cold:
.LFSB5996:
.L654:
	.cfi_def_cfa_offset 560
	.cfi_offset 3, -24
	.cfi_offset 6, -16
	movq	%rbp, %rdi
	call	_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev@PLT
	movq	520(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L661
	movq	%rbx, %rdi
.LEHB2:
	call	_Unwind_Resume@PLT
.LEHE2:
.L661:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE5996:
	.section	.gcc_except_table
.LLSDAC5996:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSEC5996-.LLSDACSBC5996
.LLSDACSBC5996:
	.uleb128 .LEHB2-.LCOLDB1
	.uleb128 .LEHE2-.LEHB2
	.uleb128 0
	.uleb128 0
.LLSDACSEC5996:
	.section	.text.unlikely
	.text
	.size	_ZL3putRKNSt10filesystem7__cxx114pathENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE, .-_ZL3putRKNSt10filesystem7__cxx114pathENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
	.section	.text.unlikely
	.size	_ZL3putRKNSt10filesystem7__cxx114pathENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE.cold, .-_ZL3putRKNSt10filesystem7__cxx114pathENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE.cold
.LCOLDE1:
	.text
.LHOTE1:
	.section	.text._ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev,"axG",@progbits,_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev
	.type	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev, @function
_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev:
.LFB6651:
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
	je	.L663
	.p2align 4,,10
	.p2align 3
.L665:
	movq	(%rbx), %rdi
	leaq	16(%rbx), %rax
	cmpq	%rax, %rdi
	je	.L664
	movq	16(%rbx), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L664:
	addq	$32, %rbx
	cmpq	%rbx, %rbp
	jne	.L665
	movq	(%r12), %rbx
.L663:
	testq	%rbx, %rbx
	je	.L662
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
.L662:
	.cfi_restore_state
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE6651:
	.size	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev, .-_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev
	.weak	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED1Ev
	.set	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED1Ev,_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv,"axG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv, @function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv:
.LFB6770:
	.cfi_startproc
	endbr64
	movq	(%rdi), %rax
	leaq	16(%rdi), %rdx
	cmpq	%rdx, %rax
	je	.L669
	movq	16(%rdi), %rsi
	movq	%rax, %rdi
	addq	$1, %rsi
	jmp	_ZdlPvm@PLT
	.p2align 4,,10
	.p2align 3
.L669:
	ret
	.cfi_endproc
.LFE6770:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv, .-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC2:
	.string	"ok"
.LC3:
	.string	"%s: %d %s\n"
	.section	.text.unlikely
.LCOLDB4:
	.text
.LHOTB4:
	.p2align 4
	.type	_ZL4toldPKcRKSt10error_code, @function
_ZL4toldPKcRKSt10error_code:
.LFB5998:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA5998
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	leaq	.LC2(%rip), %r8
	xorl	%r12d, %r12d
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	subq	$48, %rsp
	.cfi_def_cfa_offset 80
	movl	(%rsi), %ecx
	movq	%fs:40, %rax
	movq	%rax, 40(%rsp)
	xorl	%eax, %eax
	testl	%ecx, %ecx
	je	.L672
	movq	%rsi, %rbx
	movq	8(%rsi), %rsi
	movl	%ecx, %edx
	movq	%rsp, %rdi
	movl	$1, %r12d
	movq	(%rsi), %rax
.LEHB3:
	call	*32(%rax)
.LEHE3:
	movq	(%rsp), %r8
	movl	(%rbx), %ecx
.L672:
	movq	%rbp, %rdx
	leaq	.LC3(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
.LEHB4:
	call	__printf_chk@PLT
.LEHE4:
	testb	%r12b, %r12b
	jne	.L689
.L671:
	movq	40(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L690
	addq	$48, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
.L689:
	.cfi_restore_state
	movq	%rsp, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L671
.L690:
	call	__stack_chk_fail@PLT
.L679:
	endbr64
	movq	%rax, %rbx
	jmp	.L674
	.section	.gcc_except_table
.LLSDA5998:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE5998-.LLSDACSB5998
.LLSDACSB5998:
	.uleb128 .LEHB3-.LFB5998
	.uleb128 .LEHE3-.LEHB3
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB4-.LFB5998
	.uleb128 .LEHE4-.LEHB4
	.uleb128 .L679-.LFB5998
	.uleb128 0
.LLSDACSE5998:
	.text
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDAC5998
	.type	_ZL4toldPKcRKSt10error_code.cold, @function
_ZL4toldPKcRKSt10error_code.cold:
.LFSB5998:
.L674:
	.cfi_def_cfa_offset 80
	.cfi_offset 3, -32
	.cfi_offset 6, -24
	.cfi_offset 12, -16
	testb	%r12b, %r12b
	je	.L675
	movq	%rsp, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L675:
	movq	40(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L691
	movq	%rbx, %rdi
.LEHB5:
	call	_Unwind_Resume@PLT
.LEHE5:
.L691:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE5998:
	.section	.gcc_except_table
.LLSDAC5998:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSEC5998-.LLSDACSBC5998
.LLSDACSBC5998:
	.uleb128 .LEHB5-.LCOLDB4
	.uleb128 .LEHE5-.LEHB5
	.uleb128 0
	.uleb128 0
.LLSDACSEC5998:
	.section	.text.unlikely
	.text
	.size	_ZL4toldPKcRKSt10error_code, .-_ZL4toldPKcRKSt10error_code
	.section	.text.unlikely
	.size	_ZL4toldPKcRKSt10error_code.cold, .-_ZL4toldPKcRKSt10error_code.cold
.LCOLDE4:
	.text
.LHOTE4:
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC5IA4_cS1_EERKT_NS1_6formatE,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE
	.type	_ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE, @function
_ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE:
.LFB6694:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA6694
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movq	%rdi, %rbx
	movq	%rsi, %rdi
	call	strlen@PLT
	leaq	16(%rbx), %rdi
	movq	%rdi, (%rbx)
	movq	%rax, %rbp
	cmpq	$15, %rax
	ja	.L707
	cmpq	$1, %rax
	je	.L708
	testq	%rax, %rax
	jne	.L694
.L696:
	movq	%rbp, 8(%rbx)
	movb	$0, (%rdi,%rbp)
	leaq	32(%rbx), %rbp
	movq	%rbp, %rdi
.LEHB6:
	call	_ZNSt10filesystem7__cxx114path5_ListC1Ev@PLT
.LEHE6:
	movq	%rbx, %rdi
.LEHB7:
	call	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv@PLT
.LEHE7:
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
.L708:
	.cfi_restore_state
	movzbl	(%r12), %eax
	movb	%al, 16(%rbx)
	jmp	.L696
	.p2align 4,,10
	.p2align 3
.L707:
	leaq	1(%rax), %rdi
.LEHB8:
	call	_Znwm@PLT
	movq	%rbp, 16(%rbx)
	movq	%rax, (%rbx)
	movq	%rax, %rdi
.L694:
	movq	%rbp, %rdx
	movq	%r12, %rsi
	call	memcpy@PLT
	movq	(%rbx), %rdi
	jmp	.L696
.L700:
	endbr64
	movq	%rax, %r12
	jmp	.L699
.L701:
	endbr64
	movq	%rax, %r12
.L698:
	movq	%rbp, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
.L699:
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r12, %rdi
	call	_Unwind_Resume@PLT
.LEHE8:
	.cfi_endproc
.LFE6694:
	.section	.gcc_except_table
.LLSDA6694:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE6694-.LLSDACSB6694
.LLSDACSB6694:
	.uleb128 .LEHB6-.LFB6694
	.uleb128 .LEHE6-.LEHB6
	.uleb128 .L700-.LFB6694
	.uleb128 0
	.uleb128 .LEHB7-.LFB6694
	.uleb128 .LEHE7-.LEHB7
	.uleb128 .L701-.LFB6694
	.uleb128 0
	.uleb128 .LEHB8-.LFB6694
	.uleb128 .LEHE8-.LEHB8
	.uleb128 0
	.uleb128 0
.LLSDACSE6694:
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC5IA4_cS1_EERKT_NS1_6formatE,comdat
	.size	_ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE, .-_ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE
	.weak	_ZNSt10filesystem7__cxx114pathC1IA4_cS1_EERKT_NS1_6formatE
	.set	_ZNSt10filesystem7__cxx114pathC1IA4_cS1_EERKT_NS1_6formatE,_ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC5IA12_cS1_EERKT_NS1_6formatE,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE
	.type	_ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE, @function
_ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE:
.LFB6698:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA6698
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movq	%rdi, %rbx
	movq	%rsi, %rdi
	call	strlen@PLT
	leaq	16(%rbx), %rdi
	movq	%rdi, (%rbx)
	movq	%rax, %rbp
	cmpq	$15, %rax
	ja	.L724
	cmpq	$1, %rax
	je	.L725
	testq	%rax, %rax
	jne	.L711
.L713:
	movq	%rbp, 8(%rbx)
	movb	$0, (%rdi,%rbp)
	leaq	32(%rbx), %rbp
	movq	%rbp, %rdi
.LEHB9:
	call	_ZNSt10filesystem7__cxx114path5_ListC1Ev@PLT
.LEHE9:
	movq	%rbx, %rdi
.LEHB10:
	call	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv@PLT
.LEHE10:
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
.L725:
	.cfi_restore_state
	movzbl	(%r12), %eax
	movb	%al, 16(%rbx)
	jmp	.L713
	.p2align 4,,10
	.p2align 3
.L724:
	leaq	1(%rax), %rdi
.LEHB11:
	call	_Znwm@PLT
	movq	%rbp, 16(%rbx)
	movq	%rax, (%rbx)
	movq	%rax, %rdi
.L711:
	movq	%rbp, %rdx
	movq	%r12, %rsi
	call	memcpy@PLT
	movq	(%rbx), %rdi
	jmp	.L713
.L717:
	endbr64
	movq	%rax, %r12
	jmp	.L716
.L718:
	endbr64
	movq	%rax, %r12
.L715:
	movq	%rbp, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
.L716:
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r12, %rdi
	call	_Unwind_Resume@PLT
.LEHE11:
	.cfi_endproc
.LFE6698:
	.section	.gcc_except_table
.LLSDA6698:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE6698-.LLSDACSB6698
.LLSDACSB6698:
	.uleb128 .LEHB9-.LFB6698
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L717-.LFB6698
	.uleb128 0
	.uleb128 .LEHB10-.LFB6698
	.uleb128 .LEHE10-.LEHB10
	.uleb128 .L718-.LFB6698
	.uleb128 0
	.uleb128 .LEHB11-.LFB6698
	.uleb128 .LEHE11-.LEHB11
	.uleb128 0
	.uleb128 0
.LLSDACSE6698:
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC5IA12_cS1_EERKT_NS1_6formatE,comdat
	.size	_ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE, .-_ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE
	.weak	_ZNSt10filesystem7__cxx114pathC1IA12_cS1_EERKT_NS1_6formatE
	.set	_ZNSt10filesystem7__cxx114pathC1IA12_cS1_EERKT_NS1_6formatE,_ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC5IA6_cS1_EERKT_NS1_6formatE,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE
	.type	_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE, @function
_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE:
.LFB6702:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA6702
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movq	%rdi, %rbx
	movq	%rsi, %rdi
	call	strlen@PLT
	leaq	16(%rbx), %rdi
	movq	%rdi, (%rbx)
	movq	%rax, %rbp
	cmpq	$15, %rax
	ja	.L741
	cmpq	$1, %rax
	je	.L742
	testq	%rax, %rax
	jne	.L728
.L730:
	movq	%rbp, 8(%rbx)
	movb	$0, (%rdi,%rbp)
	leaq	32(%rbx), %rbp
	movq	%rbp, %rdi
.LEHB12:
	call	_ZNSt10filesystem7__cxx114path5_ListC1Ev@PLT
.LEHE12:
	movq	%rbx, %rdi
.LEHB13:
	call	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv@PLT
.LEHE13:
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
.L742:
	.cfi_restore_state
	movzbl	(%r12), %eax
	movb	%al, 16(%rbx)
	jmp	.L730
	.p2align 4,,10
	.p2align 3
.L741:
	leaq	1(%rax), %rdi
.LEHB14:
	call	_Znwm@PLT
	movq	%rbp, 16(%rbx)
	movq	%rax, (%rbx)
	movq	%rax, %rdi
.L728:
	movq	%rbp, %rdx
	movq	%r12, %rsi
	call	memcpy@PLT
	movq	(%rbx), %rdi
	jmp	.L730
.L734:
	endbr64
	movq	%rax, %r12
	jmp	.L733
.L735:
	endbr64
	movq	%rax, %r12
.L732:
	movq	%rbp, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
.L733:
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r12, %rdi
	call	_Unwind_Resume@PLT
.LEHE14:
	.cfi_endproc
.LFE6702:
	.section	.gcc_except_table
.LLSDA6702:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE6702-.LLSDACSB6702
.LLSDACSB6702:
	.uleb128 .LEHB12-.LFB6702
	.uleb128 .LEHE12-.LEHB12
	.uleb128 .L734-.LFB6702
	.uleb128 0
	.uleb128 .LEHB13-.LFB6702
	.uleb128 .LEHE13-.LEHB13
	.uleb128 .L735-.LFB6702
	.uleb128 0
	.uleb128 .LEHB14-.LFB6702
	.uleb128 .LEHE14-.LEHB14
	.uleb128 0
	.uleb128 0
.LLSDACSE6702:
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC5IA6_cS1_EERKT_NS1_6formatE,comdat
	.size	_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE, .-_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE
	.weak	_ZNSt10filesystem7__cxx114pathC1IA6_cS1_EERKT_NS1_6formatE
	.set	_ZNSt10filesystem7__cxx114pathC1IA6_cS1_EERKT_NS1_6formatE,_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC5IA11_cS1_EERKT_NS1_6formatE,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE
	.type	_ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE, @function
_ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE:
.LFB6667:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA6667
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movq	%rdi, %rbx
	movq	%rsi, %rdi
	call	strlen@PLT
	leaq	16(%rbx), %rdi
	movq	%rdi, (%rbx)
	movq	%rax, %rbp
	cmpq	$15, %rax
	ja	.L758
	cmpq	$1, %rax
	je	.L759
	testq	%rax, %rax
	jne	.L745
.L747:
	movq	%rbp, 8(%rbx)
	movb	$0, (%rdi,%rbp)
	leaq	32(%rbx), %rbp
	movq	%rbp, %rdi
.LEHB15:
	call	_ZNSt10filesystem7__cxx114path5_ListC1Ev@PLT
.LEHE15:
	movq	%rbx, %rdi
.LEHB16:
	call	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv@PLT
.LEHE16:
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
.L759:
	.cfi_restore_state
	movzbl	(%r12), %eax
	movb	%al, 16(%rbx)
	jmp	.L747
	.p2align 4,,10
	.p2align 3
.L758:
	leaq	1(%rax), %rdi
.LEHB17:
	call	_Znwm@PLT
	movq	%rbp, 16(%rbx)
	movq	%rax, (%rbx)
	movq	%rax, %rdi
.L745:
	movq	%rbp, %rdx
	movq	%r12, %rsi
	call	memcpy@PLT
	movq	(%rbx), %rdi
	jmp	.L747
.L751:
	endbr64
	movq	%rax, %r12
	jmp	.L750
.L752:
	endbr64
	movq	%rax, %r12
.L749:
	movq	%rbp, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
.L750:
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r12, %rdi
	call	_Unwind_Resume@PLT
.LEHE17:
	.cfi_endproc
.LFE6667:
	.section	.gcc_except_table
.LLSDA6667:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE6667-.LLSDACSB6667
.LLSDACSB6667:
	.uleb128 .LEHB15-.LFB6667
	.uleb128 .LEHE15-.LEHB15
	.uleb128 .L751-.LFB6667
	.uleb128 0
	.uleb128 .LEHB16-.LFB6667
	.uleb128 .LEHE16-.LEHB16
	.uleb128 .L752-.LFB6667
	.uleb128 0
	.uleb128 .LEHB17-.LFB6667
	.uleb128 .LEHE17-.LEHB17
	.uleb128 0
	.uleb128 0
.LLSDACSE6667:
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC5IA11_cS1_EERKT_NS1_6formatE,comdat
	.size	_ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE, .-_ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE
	.weak	_ZNSt10filesystem7__cxx114pathC1IA11_cS1_EERKT_NS1_6formatE
	.set	_ZNSt10filesystem7__cxx114pathC1IA11_cS1_EERKT_NS1_6formatE,_ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC5IA9_cS1_EERKT_NS1_6formatE,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
	.type	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE, @function
_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE:
.LFB6716:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA6716
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movq	%rdi, %rbx
	movq	%rsi, %rdi
	call	strlen@PLT
	leaq	16(%rbx), %rdi
	movq	%rdi, (%rbx)
	movq	%rax, %rbp
	cmpq	$15, %rax
	ja	.L775
	cmpq	$1, %rax
	je	.L776
	testq	%rax, %rax
	jne	.L762
.L764:
	movq	%rbp, 8(%rbx)
	movb	$0, (%rdi,%rbp)
	leaq	32(%rbx), %rbp
	movq	%rbp, %rdi
.LEHB18:
	call	_ZNSt10filesystem7__cxx114path5_ListC1Ev@PLT
.LEHE18:
	movq	%rbx, %rdi
.LEHB19:
	call	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv@PLT
.LEHE19:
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
.L776:
	.cfi_restore_state
	movzbl	(%r12), %eax
	movb	%al, 16(%rbx)
	jmp	.L764
	.p2align 4,,10
	.p2align 3
.L775:
	leaq	1(%rax), %rdi
.LEHB20:
	call	_Znwm@PLT
	movq	%rbp, 16(%rbx)
	movq	%rax, (%rbx)
	movq	%rax, %rdi
.L762:
	movq	%rbp, %rdx
	movq	%r12, %rsi
	call	memcpy@PLT
	movq	(%rbx), %rdi
	jmp	.L764
.L768:
	endbr64
	movq	%rax, %r12
	jmp	.L767
.L769:
	endbr64
	movq	%rax, %r12
.L766:
	movq	%rbp, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
.L767:
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r12, %rdi
	call	_Unwind_Resume@PLT
.LEHE20:
	.cfi_endproc
.LFE6716:
	.section	.gcc_except_table
.LLSDA6716:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE6716-.LLSDACSB6716
.LLSDACSB6716:
	.uleb128 .LEHB18-.LFB6716
	.uleb128 .LEHE18-.LEHB18
	.uleb128 .L768-.LFB6716
	.uleb128 0
	.uleb128 .LEHB19-.LFB6716
	.uleb128 .LEHE19-.LEHB19
	.uleb128 .L769-.LFB6716
	.uleb128 0
	.uleb128 .LEHB20-.LFB6716
	.uleb128 .LEHE20-.LEHB20
	.uleb128 0
	.uleb128 0
.LLSDACSE6716:
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC5IA9_cS1_EERKT_NS1_6formatE,comdat
	.size	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE, .-_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
	.weak	_ZNSt10filesystem7__cxx114pathC1IA9_cS1_EERKT_NS1_6formatE
	.set	_ZNSt10filesystem7__cxx114pathC1IA9_cS1_EERKT_NS1_6formatE,_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC5IA8_cS1_EERKT_NS1_6formatE,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
	.type	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE, @function
_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE:
.LFB6678:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA6678
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movq	%rdi, %rbx
	movq	%rsi, %rdi
	call	strlen@PLT
	leaq	16(%rbx), %rdi
	movq	%rdi, (%rbx)
	movq	%rax, %rbp
	cmpq	$15, %rax
	ja	.L792
	cmpq	$1, %rax
	je	.L793
	testq	%rax, %rax
	jne	.L779
.L781:
	movq	%rbp, 8(%rbx)
	movb	$0, (%rdi,%rbp)
	leaq	32(%rbx), %rbp
	movq	%rbp, %rdi
.LEHB21:
	call	_ZNSt10filesystem7__cxx114path5_ListC1Ev@PLT
.LEHE21:
	movq	%rbx, %rdi
.LEHB22:
	call	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv@PLT
.LEHE22:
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
.L793:
	.cfi_restore_state
	movzbl	(%r12), %eax
	movb	%al, 16(%rbx)
	jmp	.L781
	.p2align 4,,10
	.p2align 3
.L792:
	leaq	1(%rax), %rdi
.LEHB23:
	call	_Znwm@PLT
	movq	%rbp, 16(%rbx)
	movq	%rax, (%rbx)
	movq	%rax, %rdi
.L779:
	movq	%rbp, %rdx
	movq	%r12, %rsi
	call	memcpy@PLT
	movq	(%rbx), %rdi
	jmp	.L781
.L785:
	endbr64
	movq	%rax, %r12
	jmp	.L784
.L786:
	endbr64
	movq	%rax, %r12
.L783:
	movq	%rbp, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
.L784:
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r12, %rdi
	call	_Unwind_Resume@PLT
.LEHE23:
	.cfi_endproc
.LFE6678:
	.section	.gcc_except_table
.LLSDA6678:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE6678-.LLSDACSB6678
.LLSDACSB6678:
	.uleb128 .LEHB21-.LFB6678
	.uleb128 .LEHE21-.LEHB21
	.uleb128 .L785-.LFB6678
	.uleb128 0
	.uleb128 .LEHB22-.LFB6678
	.uleb128 .LEHE22-.LEHB22
	.uleb128 .L786-.LFB6678
	.uleb128 0
	.uleb128 .LEHB23-.LFB6678
	.uleb128 .LEHE23-.LEHB23
	.uleb128 0
	.uleb128 0
.LLSDACSE6678:
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC5IA8_cS1_EERKT_NS1_6formatE,comdat
	.size	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE, .-_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
	.weak	_ZNSt10filesystem7__cxx114pathC1IA8_cS1_EERKT_NS1_6formatE
	.set	_ZNSt10filesystem7__cxx114pathC1IA8_cS1_EERKT_NS1_6formatE,_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC5IA10_cS1_EERKT_NS1_6formatE,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE
	.type	_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE, @function
_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE:
.LFB6682:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA6682
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movq	%rdi, %rbx
	movq	%rsi, %rdi
	call	strlen@PLT
	leaq	16(%rbx), %rdi
	movq	%rdi, (%rbx)
	movq	%rax, %rbp
	cmpq	$15, %rax
	ja	.L809
	cmpq	$1, %rax
	je	.L810
	testq	%rax, %rax
	jne	.L796
.L798:
	movq	%rbp, 8(%rbx)
	movb	$0, (%rdi,%rbp)
	leaq	32(%rbx), %rbp
	movq	%rbp, %rdi
.LEHB24:
	call	_ZNSt10filesystem7__cxx114path5_ListC1Ev@PLT
.LEHE24:
	movq	%rbx, %rdi
.LEHB25:
	call	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv@PLT
.LEHE25:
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
.L810:
	.cfi_restore_state
	movzbl	(%r12), %eax
	movb	%al, 16(%rbx)
	jmp	.L798
	.p2align 4,,10
	.p2align 3
.L809:
	leaq	1(%rax), %rdi
.LEHB26:
	call	_Znwm@PLT
	movq	%rbp, 16(%rbx)
	movq	%rax, (%rbx)
	movq	%rax, %rdi
.L796:
	movq	%rbp, %rdx
	movq	%r12, %rsi
	call	memcpy@PLT
	movq	(%rbx), %rdi
	jmp	.L798
.L802:
	endbr64
	movq	%rax, %r12
	jmp	.L801
.L803:
	endbr64
	movq	%rax, %r12
.L800:
	movq	%rbp, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
.L801:
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r12, %rdi
	call	_Unwind_Resume@PLT
.LEHE26:
	.cfi_endproc
.LFE6682:
	.section	.gcc_except_table
.LLSDA6682:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE6682-.LLSDACSB6682
.LLSDACSB6682:
	.uleb128 .LEHB24-.LFB6682
	.uleb128 .LEHE24-.LEHB24
	.uleb128 .L802-.LFB6682
	.uleb128 0
	.uleb128 .LEHB25-.LFB6682
	.uleb128 .LEHE25-.LEHB25
	.uleb128 .L803-.LFB6682
	.uleb128 0
	.uleb128 .LEHB26-.LFB6682
	.uleb128 .LEHE26-.LEHB26
	.uleb128 0
	.uleb128 0
.LLSDACSE6682:
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC5IA10_cS1_EERKT_NS1_6formatE,comdat
	.size	_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE, .-_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE
	.weak	_ZNSt10filesystem7__cxx114pathC1IA10_cS1_EERKT_NS1_6formatE
	.set	_ZNSt10filesystem7__cxx114pathC1IA10_cS1_EERKT_NS1_6formatE,_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC5IA2_cS1_EERKT_NS1_6formatE,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
	.type	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE, @function
_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE:
.LFB6690:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA6690
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movq	%rdi, %rbx
	movq	%rsi, %rdi
	call	strlen@PLT
	leaq	16(%rbx), %rdi
	movq	%rdi, (%rbx)
	movq	%rax, %rbp
	cmpq	$15, %rax
	ja	.L826
	cmpq	$1, %rax
	je	.L827
	testq	%rax, %rax
	jne	.L813
.L815:
	movq	%rbp, 8(%rbx)
	movb	$0, (%rdi,%rbp)
	leaq	32(%rbx), %rbp
	movq	%rbp, %rdi
.LEHB27:
	call	_ZNSt10filesystem7__cxx114path5_ListC1Ev@PLT
.LEHE27:
	movq	%rbx, %rdi
.LEHB28:
	call	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv@PLT
.LEHE28:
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
.L827:
	.cfi_restore_state
	movzbl	(%r12), %eax
	movb	%al, 16(%rbx)
	jmp	.L815
	.p2align 4,,10
	.p2align 3
.L826:
	leaq	1(%rax), %rdi
.LEHB29:
	call	_Znwm@PLT
	movq	%rbp, 16(%rbx)
	movq	%rax, (%rbx)
	movq	%rax, %rdi
.L813:
	movq	%rbp, %rdx
	movq	%r12, %rsi
	call	memcpy@PLT
	movq	(%rbx), %rdi
	jmp	.L815
.L819:
	endbr64
	movq	%rax, %r12
	jmp	.L818
.L820:
	endbr64
	movq	%rax, %r12
.L817:
	movq	%rbp, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
.L818:
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r12, %rdi
	call	_Unwind_Resume@PLT
.LEHE29:
	.cfi_endproc
.LFE6690:
	.section	.gcc_except_table
.LLSDA6690:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE6690-.LLSDACSB6690
.LLSDACSB6690:
	.uleb128 .LEHB27-.LFB6690
	.uleb128 .LEHE27-.LEHB27
	.uleb128 .L819-.LFB6690
	.uleb128 0
	.uleb128 .LEHB28-.LFB6690
	.uleb128 .LEHE28-.LEHB28
	.uleb128 .L820-.LFB6690
	.uleb128 0
	.uleb128 .LEHB29-.LFB6690
	.uleb128 .LEHE29-.LEHB29
	.uleb128 0
	.uleb128 0
.LLSDACSE6690:
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC5IA2_cS1_EERKT_NS1_6formatE,comdat
	.size	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE, .-_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
	.weak	_ZNSt10filesystem7__cxx114pathC1IA2_cS1_EERKT_NS1_6formatE
	.set	_ZNSt10filesystem7__cxx114pathC1IA2_cS1_EERKT_NS1_6formatE,_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC5IA17_cS1_EERKT_NS1_6formatE,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE
	.type	_ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE, @function
_ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE:
.LFB6710:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA6710
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movq	%rdi, %rbx
	movq	%rsi, %rdi
	call	strlen@PLT
	leaq	16(%rbx), %rdi
	movq	%rdi, (%rbx)
	movq	%rax, %rbp
	cmpq	$15, %rax
	ja	.L843
	cmpq	$1, %rax
	je	.L844
	testq	%rax, %rax
	jne	.L830
.L832:
	movq	%rbp, 8(%rbx)
	movb	$0, (%rdi,%rbp)
	leaq	32(%rbx), %rbp
	movq	%rbp, %rdi
.LEHB30:
	call	_ZNSt10filesystem7__cxx114path5_ListC1Ev@PLT
.LEHE30:
	movq	%rbx, %rdi
.LEHB31:
	call	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv@PLT
.LEHE31:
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
.L844:
	.cfi_restore_state
	movzbl	(%r12), %eax
	movb	%al, 16(%rbx)
	jmp	.L832
	.p2align 4,,10
	.p2align 3
.L843:
	leaq	1(%rax), %rdi
.LEHB32:
	call	_Znwm@PLT
	movq	%rbp, 16(%rbx)
	movq	%rax, (%rbx)
	movq	%rax, %rdi
.L830:
	movq	%rbp, %rdx
	movq	%r12, %rsi
	call	memcpy@PLT
	movq	(%rbx), %rdi
	jmp	.L832
.L836:
	endbr64
	movq	%rax, %r12
	jmp	.L835
.L837:
	endbr64
	movq	%rax, %r12
.L834:
	movq	%rbp, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
.L835:
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r12, %rdi
	call	_Unwind_Resume@PLT
.LEHE32:
	.cfi_endproc
.LFE6710:
	.section	.gcc_except_table
.LLSDA6710:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE6710-.LLSDACSB6710
.LLSDACSB6710:
	.uleb128 .LEHB30-.LFB6710
	.uleb128 .LEHE30-.LEHB30
	.uleb128 .L836-.LFB6710
	.uleb128 0
	.uleb128 .LEHB31-.LFB6710
	.uleb128 .LEHE31-.LEHB31
	.uleb128 .L837-.LFB6710
	.uleb128 0
	.uleb128 .LEHB32-.LFB6710
	.uleb128 .LEHE32-.LEHB32
	.uleb128 0
	.uleb128 0
.LLSDACSE6710:
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC5IA17_cS1_EERKT_NS1_6formatE,comdat
	.size	_ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE, .-_ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE
	.weak	_ZNSt10filesystem7__cxx114pathC1IA17_cS1_EERKT_NS1_6formatE
	.set	_ZNSt10filesystem7__cxx114pathC1IA17_cS1_EERKT_NS1_6formatE,_ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC5IA5_cS1_EERKT_NS1_6formatE,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
	.type	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE, @function
_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE:
.LFB6686:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA6686
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movq	%rdi, %rbx
	movq	%rsi, %rdi
	call	strlen@PLT
	leaq	16(%rbx), %rdi
	movq	%rdi, (%rbx)
	movq	%rax, %rbp
	cmpq	$15, %rax
	ja	.L860
	cmpq	$1, %rax
	je	.L861
	testq	%rax, %rax
	jne	.L847
.L849:
	movq	%rbp, 8(%rbx)
	movb	$0, (%rdi,%rbp)
	leaq	32(%rbx), %rbp
	movq	%rbp, %rdi
.LEHB33:
	call	_ZNSt10filesystem7__cxx114path5_ListC1Ev@PLT
.LEHE33:
	movq	%rbx, %rdi
.LEHB34:
	call	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv@PLT
.LEHE34:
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
.L861:
	.cfi_restore_state
	movzbl	(%r12), %eax
	movb	%al, 16(%rbx)
	jmp	.L849
	.p2align 4,,10
	.p2align 3
.L860:
	leaq	1(%rax), %rdi
.LEHB35:
	call	_Znwm@PLT
	movq	%rbp, 16(%rbx)
	movq	%rax, (%rbx)
	movq	%rax, %rdi
.L847:
	movq	%rbp, %rdx
	movq	%r12, %rsi
	call	memcpy@PLT
	movq	(%rbx), %rdi
	jmp	.L849
.L853:
	endbr64
	movq	%rax, %r12
	jmp	.L852
.L854:
	endbr64
	movq	%rax, %r12
.L851:
	movq	%rbp, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
.L852:
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r12, %rdi
	call	_Unwind_Resume@PLT
.LEHE35:
	.cfi_endproc
.LFE6686:
	.section	.gcc_except_table
.LLSDA6686:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE6686-.LLSDACSB6686
.LLSDACSB6686:
	.uleb128 .LEHB33-.LFB6686
	.uleb128 .LEHE33-.LEHB33
	.uleb128 .L853-.LFB6686
	.uleb128 0
	.uleb128 .LEHB34-.LFB6686
	.uleb128 .LEHE34-.LEHB34
	.uleb128 .L854-.LFB6686
	.uleb128 0
	.uleb128 .LEHB35-.LFB6686
	.uleb128 .LEHE35-.LEHB35
	.uleb128 0
	.uleb128 0
.LLSDACSE6686:
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC5IA5_cS1_EERKT_NS1_6formatE,comdat
	.size	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE, .-_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
	.weak	_ZNSt10filesystem7__cxx114pathC1IA5_cS1_EERKT_NS1_6formatE
	.set	_ZNSt10filesystem7__cxx114pathC1IA5_cS1_EERKT_NS1_6formatE,_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC5IA7_cS1_EERKT_NS1_6formatE,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
	.type	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE, @function
_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE:
.LFB6674:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA6674
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movq	%rdi, %rbx
	movq	%rsi, %rdi
	call	strlen@PLT
	leaq	16(%rbx), %rdi
	movq	%rdi, (%rbx)
	movq	%rax, %rbp
	cmpq	$15, %rax
	ja	.L877
	cmpq	$1, %rax
	je	.L878
	testq	%rax, %rax
	jne	.L864
.L866:
	movq	%rbp, 8(%rbx)
	movb	$0, (%rdi,%rbp)
	leaq	32(%rbx), %rbp
	movq	%rbp, %rdi
.LEHB36:
	call	_ZNSt10filesystem7__cxx114path5_ListC1Ev@PLT
.LEHE36:
	movq	%rbx, %rdi
.LEHB37:
	call	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv@PLT
.LEHE37:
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
.L878:
	.cfi_restore_state
	movzbl	(%r12), %eax
	movb	%al, 16(%rbx)
	jmp	.L866
	.p2align 4,,10
	.p2align 3
.L877:
	leaq	1(%rax), %rdi
.LEHB38:
	call	_Znwm@PLT
	movq	%rbp, 16(%rbx)
	movq	%rax, (%rbx)
	movq	%rax, %rdi
.L864:
	movq	%rbp, %rdx
	movq	%r12, %rsi
	call	memcpy@PLT
	movq	(%rbx), %rdi
	jmp	.L866
.L870:
	endbr64
	movq	%rax, %r12
	jmp	.L869
.L871:
	endbr64
	movq	%rax, %r12
.L868:
	movq	%rbp, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
.L869:
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r12, %rdi
	call	_Unwind_Resume@PLT
.LEHE38:
	.cfi_endproc
.LFE6674:
	.section	.gcc_except_table
.LLSDA6674:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE6674-.LLSDACSB6674
.LLSDACSB6674:
	.uleb128 .LEHB36-.LFB6674
	.uleb128 .LEHE36-.LEHB36
	.uleb128 .L870-.LFB6674
	.uleb128 0
	.uleb128 .LEHB37-.LFB6674
	.uleb128 .LEHE37-.LEHB37
	.uleb128 .L871-.LFB6674
	.uleb128 0
	.uleb128 .LEHB38-.LFB6674
	.uleb128 .LEHE38-.LEHB38
	.uleb128 0
	.uleb128 0
.LLSDACSE6674:
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC5IA7_cS1_EERKT_NS1_6formatE,comdat
	.size	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE, .-_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
	.weak	_ZNSt10filesystem7__cxx114pathC1IA7_cS1_EERKT_NS1_6formatE
	.set	_ZNSt10filesystem7__cxx114pathC1IA7_cS1_EERKT_NS1_6formatE,_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
	.section	.rodata.str1.1
.LC5:
	.string	"basic_string::_M_create"
	.section	.text.unlikely
.LCOLDB6:
	.text
.LHOTB6:
	.p2align 4
	.type	_ZL3getRKNSt10filesystem7__cxx114pathE, @function
_ZL3getRKNSt10filesystem7__cxx114pathE:
.LFB5997:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA5997
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movl	$8, %edx
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	movq	%rdi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$568, %rsp
	.cfi_def_cfa_offset 624
	movq	(%rsi), %rsi
	movq	%fs:40, %rax
	movq	%rax, 552(%rsp)
	xorl	%eax, %eax
	leaq	32(%rsp), %rdi
	movq	%rdi, 16(%rsp)
.LEHB39:
	call	_ZNSt14basic_ifstreamIcSt11char_traitsIcEEC1EPKcSt13_Ios_Openmode@PLT
.LEHE39:
	movq	32(%rsp), %rax
	movq	-24(%rax), %rax
	movq	$0, 8(%r12)
	movq	264(%rsp,%rax), %rbx
	leaq	16(%r12), %rax
	movq	%rax, 8(%rsp)
	movq	%rax, (%r12)
	testq	%rbx, %rbx
	je	.L921
	movq	%rax, %r13
	xorl	%ebp, %ebp
	jmp	.L881
	.p2align 4,,10
	.p2align 3
.L937:
	addq	$1, %rax
	movq	%rax, 16(%rbx)
.L889:
	addq	$1, %r13
.L881:
	movq	16(%rbx), %rax
	cmpq	24(%rbx), %rax
	jnb	.L936
	cmpq	$15, %rbp
	je	.L919
	.p2align 4,,10
	.p2align 3
.L917:
	movzbl	(%rax), %eax
.L886:
	movb	%al, 0(%r13)
	addq	$1, %rbp
	movq	16(%rbx), %rax
	cmpq	24(%rbx), %rax
	jb	.L937
	movq	(%rbx), %rax
	movq	%rbx, %rdi
.LEHB40:
	call	*80(%rax)
.LEHE40:
	jmp	.L889
.L919:
	movl	$16, %r13d
	movl	$15, %r14d
	movl	$15, %ebp
	jmp	.L884
	.p2align 4,,10
	.p2align 3
.L939:
	addq	$1, %rax
	movq	%rax, 16(%rbx)
.L906:
	movq	16(%rbx), %rax
	addq	$1, %r13
	movq	%r15, %rbp
.L884:
	cmpq	24(%rbx), %rax
	jnb	.L938
	cmpq	%r14, %rbp
	je	.L909
	.p2align 4,,10
	.p2align 3
.L915:
	movzbl	(%rax), %eax
.L903:
	movq	(%r12), %rdx
	leaq	1(%rbp), %r15
	movb	%al, (%rdx,%rbp)
	movq	16(%rbx), %rax
	cmpq	24(%rbx), %rax
	jb	.L939
	movq	(%rbx), %rax
	movq	%rbx, %rdi
.LEHB41:
	call	*80(%rax)
	jmp	.L906
.L938:
	movq	(%rbx), %rax
	movq	%rbx, %rdi
	call	*72(%rax)
	addl	$1, %eax
	je	.L880
	cmpq	%r14, %rbp
	jne	.L910
.L909:
	testq	%r13, %r13
	js	.L940
	cmpq	%r13, %rbp
	jnb	.L892
	leaq	(%rbp,%rbp), %r14
	cmpq	%r14, %r13
	jnb	.L893
	testq	%r14, %r14
	js	.L894
	leaq	1(%r14), %rdi
	jmp	.L895
	.p2align 4,,10
	.p2align 3
.L892:
	movl	$1, %edi
	call	_Znwm@PLT
	movq	(%r12), %rcx
	movq	%rax, %r15
	xorl	%r14d, %r14d
.L897:
	movq	%rcx, %rsi
	movq	%rbp, %rdx
	movq	%r15, %rdi
	movq	%rcx, 24(%rsp)
	call	memcpy@PLT
	movq	24(%rsp), %rcx
.L899:
	cmpq	%rcx, 8(%rsp)
	je	.L901
	movq	16(%r12), %rax
	movq	%rcx, %rdi
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L901:
	movq	%r15, (%r12)
	movq	%r14, 16(%r12)
.L910:
	movq	16(%rbx), %rax
	cmpq	24(%rbx), %rax
	jb	.L915
	movq	(%rbx), %rax
	movq	%rbx, %rdi
	call	*72(%rax)
	cmpl	$-1, %eax
	jne	.L903
	jmp	.L904
.L893:
	movq	%rbp, %rdi
	addq	$2, %rdi
	js	.L894
	movq	%r13, %r14
.L895:
	call	_Znwm@PLT
	movq	(%r12), %rcx
	movq	%rax, %r15
	cmpq	$1, %rbp
	jne	.L898
	movzbl	(%rcx), %eax
	movb	%al, (%r15)
	jmp	.L899
.L894:
	movq	552(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L932
	call	_ZSt17__throw_bad_allocv@PLT
.LEHE41:
.L898:
	testq	%rbp, %rbp
	je	.L899
	jmp	.L897
.L921:
	xorl	%ebp, %ebp
.L880:
	movq	(%r12), %rax
	movq	16(%rsp), %rdi
	movq	%rbp, 8(%r12)
	movb	$0, (%rax,%rbp)
	call	_ZNSt14basic_ifstreamIcSt11char_traitsIcEED1Ev@PLT
	movq	552(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L932
	addq	$568, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	movq	%r12, %rax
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
.L936:
	.cfi_restore_state
	movq	(%rbx), %rax
	movq	%rbx, %rdi
.LEHB42:
	call	*72(%rax)
	addl	$1, %eax
	je	.L880
	movq	16(%rbx), %rax
	cmpq	$15, %rbp
	je	.L919
	cmpq	24(%rbx), %rax
	jb	.L917
	movq	(%rbx), %rax
	movq	%rbx, %rdi
	call	*72(%rax)
.LEHE42:
	cmpl	$-1, %eax
	jne	.L886
	jmp	.L887
.L940:
	movq	552(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L932
	leaq	.LC5(%rip), %rdi
.LEHB43:
	call	_ZSt20__throw_length_errorPKc@PLT
.LEHE43:
.L932:
	call	__stack_chk_fail@PLT
.L923:
	endbr64
	movq	%rax, %rbx
	jmp	.L913
.L924:
	endbr64
	movq	%rax, %rbx
	jmp	.L912
	.section	.gcc_except_table
.LLSDA5997:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE5997-.LLSDACSB5997
.LLSDACSB5997:
	.uleb128 .LEHB39-.LFB5997
	.uleb128 .LEHE39-.LEHB39
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB40-.LFB5997
	.uleb128 .LEHE40-.LEHB40
	.uleb128 .L923-.LFB5997
	.uleb128 0
	.uleb128 .LEHB41-.LFB5997
	.uleb128 .LEHE41-.LEHB41
	.uleb128 .L924-.LFB5997
	.uleb128 0
	.uleb128 .LEHB42-.LFB5997
	.uleb128 .LEHE42-.LEHB42
	.uleb128 .L923-.LFB5997
	.uleb128 0
	.uleb128 .LEHB43-.LFB5997
	.uleb128 .LEHE43-.LEHB43
	.uleb128 .L924-.LFB5997
	.uleb128 0
.LLSDACSE5997:
	.text
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDAC5997
	.type	_ZL3getRKNSt10filesystem7__cxx114pathE.cold, @function
_ZL3getRKNSt10filesystem7__cxx114pathE.cold:
.LFSB5997:
.L887:
	.cfi_def_cfa_offset 624
	.cfi_offset 3, -56
	.cfi_offset 6, -48
	.cfi_offset 12, -40
	.cfi_offset 13, -32
	.cfi_offset 14, -24
	.cfi_offset 15, -16
	movb	$-1, 16(%r12,%rbp)
	movq	16, %rax
	ud2
.L904:
	movq	(%r12), %rax
	movb	$-1, (%rax,%rbp)
	movq	16, %rax
	ud2
.L912:
	movq	%r12, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L913:
	movq	16(%rsp), %rdi
	call	_ZNSt14basic_ifstreamIcSt11char_traitsIcEED1Ev@PLT
	movq	552(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L941
	movq	%rbx, %rdi
.LEHB44:
	call	_Unwind_Resume@PLT
.LEHE44:
.L941:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE5997:
	.section	.gcc_except_table
.LLSDAC5997:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSEC5997-.LLSDACSBC5997
.LLSDACSBC5997:
	.uleb128 .LEHB44-.LCOLDB6
	.uleb128 .LEHE44-.LEHB44
	.uleb128 0
	.uleb128 0
.LLSDACSEC5997:
	.section	.text.unlikely
	.text
	.size	_ZL3getRKNSt10filesystem7__cxx114pathE, .-_ZL3getRKNSt10filesystem7__cxx114pathE
	.section	.text.unlikely
	.size	_ZL3getRKNSt10filesystem7__cxx114pathE.cold, .-_ZL3getRKNSt10filesystem7__cxx114pathE.cold
.LCOLDE6:
	.text
.LHOTE6:
	.section	.text._ZNSt10filesystem7__cxx11dvERKNS0_4pathES3_,"axG",@progbits,_ZNSt10filesystem7__cxx11dvERKNS0_4pathES3_,comdat
	.p2align 4
	.weak	_ZNSt10filesystem7__cxx11dvERKNS0_4pathES3_
	.type	_ZNSt10filesystem7__cxx11dvERKNS0_4pathES3_, @function
_ZNSt10filesystem7__cxx11dvERKNS0_4pathES3_:
.LFB5629:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA5629
	endbr64
	pushq	%r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	pushq	%r13
	.cfi_def_cfa_offset 24
	.cfi_offset 13, -24
	movq	%rdx, %r13
	pushq	%r12
	.cfi_def_cfa_offset 32
	.cfi_offset 12, -32
	pushq	%rbp
	.cfi_def_cfa_offset 40
	.cfi_offset 6, -40
	movq	%rsi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -48
	movq	8(%rsi), %r12
	movq	%rdi, %rbx
	addq	$16, %rdi
	movq	%rdi, (%rbx)
	movq	(%rsi), %r14
	cmpq	$15, %r12
	ja	.L962
	cmpq	$1, %r12
	jne	.L947
	movzbl	(%r14), %eax
	movb	%al, 16(%rbx)
.L948:
	movq	%r12, 8(%rbx)
	leaq	32(%rbp), %rsi
	movb	$0, (%rdi,%r12)
	leaq	32(%rbx), %r12
	movq	%r12, %rdi
.LEHB45:
	call	_ZNSt10filesystem7__cxx114path5_ListC1ERKS2_@PLT
.LEHE45:
	movq	%r13, %rsi
	movq	%rbx, %rdi
.LEHB46:
	call	_ZNSt10filesystem7__cxx114pathdVERKS1_@PLT
.LEHE46:
	movq	%rbx, %rax
	popq	%rbx
	.cfi_remember_state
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
	.p2align 4,,10
	.p2align 3
.L947:
	.cfi_restore_state
	testq	%r12, %r12
	je	.L948
	movq	%r12, %rdx
	movq	%r14, %rsi
	call	memcpy@PLT
	movq	(%rbx), %rdi
	jmp	.L948
	.p2align 4,,10
	.p2align 3
.L962:
	testq	%r12, %r12
	js	.L963
	movq	%r12, %rdi
	addq	$1, %rdi
	js	.L964
.LEHB47:
	call	_Znwm@PLT
	movq	%r12, 16(%rbx)
	movq	%r12, %rdx
	movq	%r14, %rsi
	movq	%rax, (%rbx)
	movq	%rax, %rdi
	call	memcpy@PLT
	movq	(%rbx), %rdi
	jmp	.L948
	.p2align 4,,10
	.p2align 3
.L964:
	call	_ZSt17__throw_bad_allocv@PLT
.L963:
	leaq	.LC5(%rip), %rdi
	call	_ZSt20__throw_length_errorPKc@PLT
.L954:
	endbr64
	movq	%rax, %rbp
	jmp	.L951
.L953:
	endbr64
	movq	%rax, %rbp
	jmp	.L952
.L951:
	jmp	.L961
.L952:
	movq	%r12, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
.L961:
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%rbp, %rdi
	call	_Unwind_Resume@PLT
.LEHE47:
	.cfi_endproc
.LFE5629:
	.section	.gcc_except_table
.LLSDA5629:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE5629-.LLSDACSB5629
.LLSDACSB5629:
	.uleb128 .LEHB45-.LFB5629
	.uleb128 .LEHE45-.LEHB45
	.uleb128 .L954-.LFB5629
	.uleb128 0
	.uleb128 .LEHB46-.LFB5629
	.uleb128 .LEHE46-.LEHB46
	.uleb128 .L953-.LFB5629
	.uleb128 0
	.uleb128 .LEHB47-.LFB5629
	.uleb128 .LEHE47-.LEHB47
	.uleb128 0
	.uleb128 0
.LLSDACSE5629:
	.section	.text._ZNSt10filesystem7__cxx11dvERKNS0_4pathES3_,"axG",@progbits,_ZNSt10filesystem7__cxx11dvERKNS0_4pathES3_,comdat
	.size	_ZNSt10filesystem7__cxx11dvERKNS0_4pathES3_, .-_ZNSt10filesystem7__cxx11dvERKNS0_4pathES3_
	.section	.text._ZNSt10filesystem7__cxx1115directory_entryC2ERKNS0_4pathE,"axG",@progbits,_ZNSt10filesystem7__cxx1115directory_entryC5ERKNS0_4pathE,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt10filesystem7__cxx1115directory_entryC2ERKNS0_4pathE
	.type	_ZNSt10filesystem7__cxx1115directory_entryC2ERKNS0_4pathE, @function
_ZNSt10filesystem7__cxx1115directory_entryC2ERKNS0_4pathE:
.LFB5726:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA5726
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
	movq	%rsi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	movq	%rdi, %rbx
	addq	$16, %rdi
	subq	$8, %rsp
	.cfi_def_cfa_offset 48
	movq	8(%rsi), %r12
	movq	%rdi, (%rbx)
	movq	(%rsi), %r13
	cmpq	$15, %r12
	ja	.L985
	cmpq	$1, %r12
	jne	.L970
	movzbl	0(%r13), %eax
	movb	%al, 16(%rbx)
.L971:
	movq	%r12, 8(%rbx)
	leaq	32(%rbp), %rsi
	movb	$0, (%rdi,%r12)
	leaq	32(%rbx), %r12
	movq	%r12, %rdi
.LEHB48:
	call	_ZNSt10filesystem7__cxx114path5_ListC1ERKS2_@PLT
.LEHE48:
	movb	$0, 40(%rbx)
	movq	%rbx, %rdi
.LEHB49:
	call	_ZNSt10filesystem14symlink_statusERKNS_7__cxx114pathE@PLT
.LEHE49:
	movb	%al, 40(%rbx)
	addq	$8, %rsp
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
.L970:
	.cfi_restore_state
	testq	%r12, %r12
	je	.L971
	movq	%r12, %rdx
	movq	%r13, %rsi
	call	memcpy@PLT
	movq	(%rbx), %rdi
	jmp	.L971
	.p2align 4,,10
	.p2align 3
.L985:
	testq	%r12, %r12
	js	.L986
	movq	%r12, %rdi
	addq	$1, %rdi
	js	.L987
.LEHB50:
	call	_Znwm@PLT
	movq	%r12, 16(%rbx)
	movq	%r12, %rdx
	movq	%r13, %rsi
	movq	%rax, (%rbx)
	movq	%rax, %rdi
	call	memcpy@PLT
	movq	(%rbx), %rdi
	jmp	.L971
	.p2align 4,,10
	.p2align 3
.L987:
	call	_ZSt17__throw_bad_allocv@PLT
.L986:
	leaq	.LC5(%rip), %rdi
	call	_ZSt20__throw_length_errorPKc@PLT
.L977:
	endbr64
	movq	%rax, %rbp
	jmp	.L974
.L976:
	endbr64
	movq	%rax, %rbp
	jmp	.L975
.L974:
	jmp	.L984
.L975:
	movq	%r12, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
.L984:
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%rbp, %rdi
	call	_Unwind_Resume@PLT
.LEHE50:
	.cfi_endproc
.LFE5726:
	.section	.gcc_except_table
.LLSDA5726:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE5726-.LLSDACSB5726
.LLSDACSB5726:
	.uleb128 .LEHB48-.LFB5726
	.uleb128 .LEHE48-.LEHB48
	.uleb128 .L977-.LFB5726
	.uleb128 0
	.uleb128 .LEHB49-.LFB5726
	.uleb128 .LEHE49-.LEHB49
	.uleb128 .L976-.LFB5726
	.uleb128 0
	.uleb128 .LEHB50-.LFB5726
	.uleb128 .LEHE50-.LEHB50
	.uleb128 0
	.uleb128 0
.LLSDACSE5726:
	.section	.text._ZNSt10filesystem7__cxx1115directory_entryC2ERKNS0_4pathE,"axG",@progbits,_ZNSt10filesystem7__cxx1115directory_entryC5ERKNS0_4pathE,comdat
	.size	_ZNSt10filesystem7__cxx1115directory_entryC2ERKNS0_4pathE, .-_ZNSt10filesystem7__cxx1115directory_entryC2ERKNS0_4pathE
	.weak	_ZNSt10filesystem7__cxx1115directory_entryC1ERKNS0_4pathE
	.set	_ZNSt10filesystem7__cxx1115directory_entryC1ERKNS0_4pathE,_ZNSt10filesystem7__cxx1115directory_entryC2ERKNS0_4pathE
	.section	.text._ZNKSt10filesystem7__cxx114path8filenameEv,"axG",@progbits,_ZNKSt10filesystem7__cxx114path8filenameEv,comdat
	.align 2
	.p2align 4
	.weak	_ZNKSt10filesystem7__cxx114path8filenameEv
	.type	_ZNKSt10filesystem7__cxx114path8filenameEv, @function
_ZNKSt10filesystem7__cxx114path8filenameEv:
.LFB5696:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA5696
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
	movq	%rdi, %rbx
	subq	$8, %rsp
	.cfi_def_cfa_offset 48
	movq	8(%rsi), %r12
	testq	%r12, %r12
	je	.L1018
	movzbl	32(%rsi), %eax
	movq	%rsi, %rbp
	andl	$3, %eax
	cmpb	$3, %al
	je	.L1019
	testb	%al, %al
	jne	.L998
	movq	(%rsi), %rax
	cmpb	$47, -1(%rax,%r12)
	je	.L1020
	leaq	32(%rsi), %rdi
	call	_ZNKSt10filesystem7__cxx114path5_List3endEv@PLT
	movzbl	32(%rbp), %edx
	andl	$3, %edx
	jne	.L1001
	movq	-16(%rax), %rdx
	leaq	-48(%rax), %rbp
	andl	$3, %edx
.L1001:
	cmpb	$3, %dl
	je	.L1021
.L998:
	leaq	16(%rbx), %rax
	movq	$0, 8(%rbx)
	leaq	32(%rbx), %rdi
	movq	%rax, (%rbx)
	movb	$0, 16(%rbx)
	call	_ZNSt10filesystem7__cxx114path5_ListC1Ev@PLT
.L988:
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	movq	%rbx, %rax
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
.L1018:
	.cfi_restore_state
	leaq	16(%rdi), %rax
	movq	$0, 8(%rdi)
	leaq	32(%rdi), %rdi
	movq	%rax, -32(%rdi)
	movb	$0, -16(%rdi)
	call	_ZNSt10filesystem7__cxx114path5_ListC1Ev@PLT
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	movq	%rbx, %rax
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
.L1019:
	.cfi_restore_state
	leaq	16(%rdi), %rdi
	movq	%rdi, (%rbx)
	movq	(%rsi), %r13
	cmpq	$15, %r12
	ja	.L1022
	cmpq	$1, %r12
	jne	.L995
	movzbl	0(%r13), %eax
	movb	%al, 16(%rbx)
.L996:
	movq	%r12, 8(%rbx)
	leaq	32(%rbp), %rsi
	movb	$0, (%rdi,%r12)
	leaq	32(%rbx), %rdi
.LEHB51:
	call	_ZNSt10filesystem7__cxx114path5_ListC1ERKS2_@PLT
.LEHE51:
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	movq	%rbx, %rax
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
.L1020:
	.cfi_restore_state
	leaq	16(%rdi), %rax
	movq	$0, 8(%rdi)
	leaq	32(%rdi), %rdi
	movq	%rax, -32(%rdi)
	movb	$0, -16(%rdi)
	call	_ZNSt10filesystem7__cxx114path5_ListC1Ev@PLT
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	movq	%rbx, %rax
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
.L1022:
	.cfi_restore_state
	testq	%r12, %r12
	js	.L1003
	movq	%r12, %rdi
	addq	$1, %rdi
	js	.L1004
.LEHB52:
	call	_Znwm@PLT
.LEHE52:
	movq	%r12, 16(%rbx)
	movq	%rax, (%rbx)
	movq	%rax, %rdi
.L995:
	movq	%r12, %rdx
	movq	%r13, %rsi
	call	memcpy@PLT
	movq	(%rbx), %rdi
	jmp	.L996
	.p2align 4,,10
	.p2align 3
.L1021:
	movq	8(%rbp), %r12
	leaq	16(%rbx), %rdi
	movq	%rdi, (%rbx)
	movq	0(%rbp), %r13
	cmpq	$15, %r12
	ja	.L1023
	cmpq	$1, %r12
	je	.L1024
	testq	%r12, %r12
	jne	.L1005
.L1007:
	movq	%r12, 8(%rbx)
	leaq	32(%rbp), %rsi
	movb	$0, (%rdi,%r12)
	leaq	32(%rbx), %rdi
.LEHB53:
	call	_ZNSt10filesystem7__cxx114path5_ListC1ERKS2_@PLT
.LEHE53:
	jmp	.L988
	.p2align 4,,10
	.p2align 3
.L1023:
	testq	%r12, %r12
	js	.L1003
	movq	%r12, %rdi
	addq	$1, %rdi
	js	.L1004
.LEHB54:
	call	_Znwm@PLT
	movq	%r12, 16(%rbx)
	movq	%rax, (%rbx)
	movq	%rax, %rdi
.L1005:
	movq	%r12, %rdx
	movq	%r13, %rsi
	call	memcpy@PLT
	movq	(%rbx), %rdi
	jmp	.L1007
	.p2align 4,,10
	.p2align 3
.L1024:
	movzbl	0(%r13), %eax
	movb	%al, 16(%rbx)
	jmp	.L1007
.L1004:
	call	_ZSt17__throw_bad_allocv@PLT
.L1003:
	leaq	.LC5(%rip), %rdi
	call	_ZSt20__throw_length_errorPKc@PLT
.L1012:
	endbr64
.L1017:
	movq	%rax, %rbp
	jmp	.L1010
.L1011:
	endbr64
	jmp	.L1017
.L1010:
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%rbp, %rdi
	call	_Unwind_Resume@PLT
.LEHE54:
	.cfi_endproc
.LFE5696:
	.section	.gcc_except_table
.LLSDA5696:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE5696-.LLSDACSB5696
.LLSDACSB5696:
	.uleb128 .LEHB51-.LFB5696
	.uleb128 .LEHE51-.LEHB51
	.uleb128 .L1011-.LFB5696
	.uleb128 0
	.uleb128 .LEHB52-.LFB5696
	.uleb128 .LEHE52-.LEHB52
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB53-.LFB5696
	.uleb128 .LEHE53-.LEHB53
	.uleb128 .L1012-.LFB5696
	.uleb128 0
	.uleb128 .LEHB54-.LFB5696
	.uleb128 .LEHE54-.LEHB54
	.uleb128 0
	.uleb128 0
.LLSDACSE5696:
	.section	.text._ZNKSt10filesystem7__cxx114path8filenameEv,"axG",@progbits,_ZNKSt10filesystem7__cxx114path8filenameEv,comdat
	.size	_ZNKSt10filesystem7__cxx114path8filenameEv, .-_ZNKSt10filesystem7__cxx114path8filenameEv
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEmmPKcm,"axG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEmmPKcm,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEmmPKcm
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEmmPKcm, @function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEmmPKcm:
.LFB7037:
	.cfi_startproc
	endbr64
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
	movq	%rcx, %r12
	leaq	(%rsi,%rdx), %rcx
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	movq	%rsi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	movq	%rdi, %rbx
	subq	$40, %rsp
	.cfi_def_cfa_offset 96
	movq	8(%rdi), %rax
	movq	%rcx, 24(%rsp)
	movq	%rax, %rsi
	subq	%rcx, %rsi
	movq	%r8, %rcx
	subq	%rdx, %rcx
	movq	%rsi, 8(%rsp)
	leaq	(%rcx,%rax), %r15
	cmpq	(%rdi), %r14
	je	.L1038
	movq	16(%rdi), %rax
.L1026:
	testq	%r15, %r15
	js	.L1052
	cmpq	%r15, %rax
	jnb	.L1028
	addq	%rax, %rax
	cmpq	%rax, %r15
	jnb	.L1028
	testq	%rax, %rax
	js	.L1029
	leaq	1(%rax), %rdi
	movq	%rax, %r15
	jmp	.L1030
	.p2align 4,,10
	.p2align 3
.L1028:
	movq	%r15, %rdi
	addq	$1, %rdi
	js	.L1029
.L1030:
	movq	%r8, 16(%rsp)
	call	_Znwm@PLT
	testq	%rbp, %rbp
	movq	16(%rsp), %r8
	movq	%rax, %r13
	je	.L1031
	movq	(%rbx), %rsi
	cmpq	$1, %rbp
	je	.L1053
	movq	%rbp, %rdx
	movq	%rax, %rdi
	movq	%r8, 16(%rsp)
	call	memcpy@PLT
	movq	16(%rsp), %r8
.L1031:
	testq	%r12, %r12
	je	.L1033
	testq	%r8, %r8
	je	.L1033
	leaq	0(%r13,%rbp), %rdi
	cmpq	$1, %r8
	je	.L1054
	movq	%r8, %rdx
	movq	%r12, %rsi
	movq	%r8, 16(%rsp)
	call	memcpy@PLT
	movq	16(%rsp), %r8
.L1033:
	movq	8(%rsp), %rax
	movq	(%rbx), %r12
	testq	%rax, %rax
	jne	.L1055
.L1035:
	cmpq	%r14, %r12
	je	.L1037
	movq	16(%rbx), %rax
	movq	%r12, %rdi
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1037:
	movq	%r13, (%rbx)
	movq	%r15, 16(%rbx)
	addq	$40, %rsp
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
.L1055:
	.cfi_restore_state
	movq	24(%rsp), %rsi
	addq	%rbp, %r8
	leaq	0(%r13,%r8), %rdi
	addq	%r12, %rsi
	cmpq	$1, %rax
	je	.L1056
	movq	8(%rsp), %rdx
	call	memcpy@PLT
	jmp	.L1035
	.p2align 4,,10
	.p2align 3
.L1029:
	call	_ZSt17__throw_bad_allocv@PLT
	.p2align 4,,10
	.p2align 3
.L1038:
	movl	$15, %eax
	jmp	.L1026
	.p2align 4,,10
	.p2align 3
.L1053:
	movzbl	(%rsi), %eax
	movb	%al, 0(%r13)
	jmp	.L1031
	.p2align 4,,10
	.p2align 3
.L1054:
	movzbl	(%r12), %eax
	movq	(%rbx), %r12
	movb	%al, (%rdi)
	movq	8(%rsp), %rax
	testq	%rax, %rax
	je	.L1035
	jmp	.L1055
	.p2align 4,,10
	.p2align 3
.L1056:
	movzbl	(%rsi), %eax
	movb	%al, (%rdi)
	jmp	.L1035
.L1052:
	leaq	.LC5(%rip), %rdi
	call	_ZSt20__throw_length_errorPKc@PLT
	.cfi_endproc
.LFE7037:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEmmPKcm, .-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEmmPKcm
	.section	.rodata._ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_.str1.1,"aMS",@progbits,1
.LC7:
	.string	"vector::_M_realloc_insert"
	.section	.text._ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_,"axG",@progbits,_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
	.type	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_, @function
_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_:
.LFB7096:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA7096
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	movq	%rdx, %r14
	movabsq	$288230376151711743, %rdx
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
	subq	$40, %rsp
	.cfi_def_cfa_offset 96
	movq	8(%rdi), %r15
	movq	(%rdi), %rbp
	movq	%r15, %rax
	subq	%rbp, %rax
	sarq	$5, %rax
	cmpq	%rdx, %rax
	je	.L1123
	movq	%rsi, %r13
	movq	%rdi, %r12
	movq	%rsi, %rbx
	subq	%rbp, %r13
	cmpq	%r15, %rbp
	je	.L1124
	leaq	(%rax,%rax), %rdi
	movq	%rdi, 16(%rsp)
	cmpq	%rax, %rdi
	jb	.L1097
	testq	%rdi, %rdi
	jne	.L1125
	movq	$0, 8(%rsp)
.L1063:
	movq	8(%rsp), %rax
	addq	%rax, %r13
	movq	(%r14), %rax
	movq	8(%r14), %r14
	leaq	16(%r13), %rdi
	movq	%rdi, 0(%r13)
	movq	%rax, 24(%rsp)
	cmpq	$15, %r14
	ja	.L1126
	cmpq	$1, %r14
	je	.L1127
	testq	%r14, %r14
	jne	.L1067
.L1069:
	movq	%r14, 8(%r13)
	movb	$0, (%rdi,%r14)
	cmpq	%rbp, %rbx
	je	.L1099
.L1134:
	movq	8(%rsp), %rdx
	leaq	16(%rbp), %rax
	leaq	16(%rbx), %r8
	jmp	.L1080
	.p2align 4,,10
	.p2align 3
.L1072:
	movq	%rcx, (%rdx)
	movq	(%rax), %rcx
	movq	%rcx, 16(%rdx)
.L1079:
	addq	$32, %rax
	movq	%rdi, 8(%rdx)
	addq	$32, %rdx
	cmpq	%rax, %r8
	je	.L1128
.L1080:
	leaq	16(%rdx), %rsi
	movq	-8(%rax), %rdi
	movq	%rsi, (%rdx)
	movq	-16(%rax), %rcx
	cmpq	%rax, %rcx
	jne	.L1072
	leaq	1(%rdi), %rcx
	cmpl	$8, %ecx
	jnb	.L1073
	testb	$4, %cl
	jne	.L1129
	testl	%ecx, %ecx
	je	.L1079
	movzbl	(%rax), %edi
	movb	%dil, (%rsi)
	testb	$2, %cl
	jne	.L1118
.L1122:
	movq	-8(%rax), %rdi
	jmp	.L1079
	.p2align 4,,10
	.p2align 3
.L1097:
	movabsq	$9223372036854775776, %rdi
	movq	%rdx, 16(%rsp)
.L1062:
.LEHB55:
	call	_Znwm@PLT
.LEHE55:
	movq	%rax, 8(%rsp)
	jmp	.L1063
	.p2align 4,,10
	.p2align 3
.L1128:
	movq	8(%rsp), %rax
	movq	%rbx, %r13
	subq	%rbp, %r13
	addq	%rax, %r13
.L1071:
	addq	$32, %r13
	cmpq	%r15, %rbx
	je	.L1081
	leaq	16(%rbx), %rax
	leaq	16(%r15), %rdi
	movq	%r13, %rdx
	jmp	.L1090
	.p2align 4,,10
	.p2align 3
.L1082:
	movq	%rcx, (%rdx)
	movq	(%rax), %rcx
	movq	%rcx, 16(%rdx)
.L1089:
	addq	$32, %rax
	movq	%r8, 8(%rdx)
	addq	$32, %rdx
	cmpq	%rax, %rdi
	je	.L1130
.L1090:
	movq	-16(%rax), %rcx
	leaq	16(%rdx), %rsi
	movq	-8(%rax), %r8
	movq	%rsi, (%rdx)
	cmpq	%rcx, %rax
	jne	.L1082
	leaq	1(%r8), %rcx
	cmpl	$8, %ecx
	jnb	.L1083
	testb	$4, %cl
	jne	.L1131
	testl	%ecx, %ecx
	je	.L1089
	movzbl	(%rax), %r9d
	movb	%r9b, (%rsi)
	testb	$2, %cl
	je	.L1089
	movl	%ecx, %ecx
	movzwl	-2(%rax,%rcx), %r9d
	movw	%r9w, -2(%rsi,%rcx)
	jmp	.L1089
	.p2align 4,,10
	.p2align 3
.L1130:
	movq	%r15, %rax
	subq	%rbx, %rax
	addq	%rax, %r13
.L1081:
	testq	%rbp, %rbp
	je	.L1091
	movq	16(%r12), %rsi
	movq	%rbp, %rdi
	subq	%rbp, %rsi
	call	_ZdlPvm@PLT
.L1091:
	movq	16(%rsp), %rax
	movq	8(%rsp), %rbx
	movq	%r13, 8(%r12)
	salq	$5, %rax
	movq	%rbx, (%r12)
	addq	%rbx, %rax
	movq	%rax, 16(%r12)
	addq	$40, %rsp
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
.L1083:
	.cfi_restore_state
	movq	(%rax), %r9
	movq	%r9, (%rsi)
	movl	%ecx, %r9d
	movq	-8(%rax,%r9), %r10
	movq	%r10, -8(%rsi,%r9)
	leaq	24(%rdx), %r9
	movq	%rax, %r10
	andq	$-8, %r9
	subq	%r9, %rsi
	addl	%esi, %ecx
	subq	%rsi, %r10
	andl	$-8, %ecx
	cmpl	$8, %ecx
	jb	.L1089
	andl	$-8, %ecx
	xorl	%esi, %esi
.L1087:
	movl	%esi, %r11d
	addl	$8, %esi
	movq	(%r10,%r11), %r14
	movq	%r14, (%r9,%r11)
	cmpl	%ecx, %esi
	jb	.L1087
	jmp	.L1089
	.p2align 4,,10
	.p2align 3
.L1073:
	movq	(%rax), %rdi
	movq	%rax, %r10
	movq	%rdi, (%rsi)
	movl	%ecx, %edi
	movq	-8(%rax,%rdi), %r9
	movq	%r9, -8(%rsi,%rdi)
	leaq	24(%rdx), %r9
	andq	$-8, %r9
	subq	%r9, %rsi
	addl	%esi, %ecx
	subq	%rsi, %r10
	andl	$-8, %ecx
	cmpl	$8, %ecx
	jb	.L1122
	andl	$-8, %ecx
	xorl	%esi, %esi
.L1077:
	movl	%esi, %edi
	addl	$8, %esi
	movq	(%r10,%rdi), %r11
	movq	%r11, (%r9,%rdi)
	cmpl	%ecx, %esi
	jb	.L1077
	jmp	.L1122
	.p2align 4,,10
	.p2align 3
.L1124:
	addq	$1, %rax
	jc	.L1097
	movabsq	$288230376151711743, %rdx
	cmpq	%rdx, %rax
	cmovbe	%rax, %rdx
	movq	%rdx, %rdi
	movq	%rdx, 16(%rsp)
	salq	$5, %rdi
	jmp	.L1062
	.p2align 4,,10
	.p2align 3
.L1126:
	testq	%r14, %r14
	js	.L1132
	movq	%r14, %rdi
	addq	$1, %rdi
	js	.L1133
.LEHB56:
	call	_Znwm@PLT
	movq	%rax, 0(%r13)
	movq	%rax, %rdi
	movq	%r14, 16(%r13)
.L1067:
	movq	24(%rsp), %rsi
	movq	%r14, %rdx
	call	memcpy@PLT
	movq	0(%r13), %rdi
	movq	%r14, 8(%r13)
	movb	$0, (%rdi,%r14)
	cmpq	%rbp, %rbx
	jne	.L1134
.L1099:
	movq	8(%rsp), %r13
	jmp	.L1071
	.p2align 4,,10
	.p2align 3
.L1127:
	movq	24(%rsp), %rax
	movzbl	(%rax), %eax
	movb	%al, 16(%r13)
	jmp	.L1069
.L1131:
	movl	(%rax), %r9d
	movl	%ecx, %ecx
	movl	%r9d, (%rsi)
	movl	-4(%rax,%rcx), %r9d
	movl	%r9d, -4(%rsi,%rcx)
	jmp	.L1089
.L1129:
	movl	(%rax), %edi
	movl	%ecx, %ecx
	movl	%edi, (%rsi)
	movl	-4(%rax,%rcx), %edi
	movl	%edi, -4(%rsi,%rcx)
	movq	-8(%rax), %rdi
	jmp	.L1079
.L1133:
	call	_ZSt17__throw_bad_allocv@PLT
.L1118:
	movl	%ecx, %ecx
	movzwl	-2(%rax,%rcx), %edi
	movw	%di, -2(%rsi,%rcx)
	movq	-8(%rax), %rdi
	jmp	.L1079
.L1125:
	movabsq	$288230376151711743, %rax
	cmpq	%rax, %rdi
	cmovbe	%rdi, %rax
	movq	%rax, 16(%rsp)
	salq	$5, %rax
	movq	%rax, %rdi
	jmp	.L1062
.L1132:
	leaq	.LC5(%rip), %rdi
	call	_ZSt20__throw_length_errorPKc@PLT
.LEHE56:
.L1123:
	leaq	.LC7(%rip), %rdi
.LEHB57:
	call	_ZSt20__throw_length_errorPKc@PLT
.LEHE57:
.L1100:
	endbr64
	movq	%rax, %rdi
.L1092:
	call	__cxa_begin_catch@PLT
	cmpq	$0, 8(%rsp)
	jne	.L1093
	movq	%r13, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1094:
.LEHB58:
	call	__cxa_rethrow@PLT
.LEHE58:
.L1093:
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdi
	salq	$5, %rsi
	call	_ZdlPvm@PLT
	jmp	.L1094
.L1101:
	endbr64
	movq	%rax, %rbx
.L1095:
	call	__cxa_end_catch@PLT
	movq	%rbx, %rdi
.LEHB59:
	call	_Unwind_Resume@PLT
.LEHE59:
	.cfi_endproc
.LFE7096:
	.section	.gcc_except_table
	.align 4
.LLSDA7096:
	.byte	0xff
	.byte	0x9b
	.uleb128 .LLSDATT7096-.LLSDATTD7096
.LLSDATTD7096:
	.byte	0x1
	.uleb128 .LLSDACSE7096-.LLSDACSB7096
.LLSDACSB7096:
	.uleb128 .LEHB55-.LFB7096
	.uleb128 .LEHE55-.LEHB55
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB56-.LFB7096
	.uleb128 .LEHE56-.LEHB56
	.uleb128 .L1100-.LFB7096
	.uleb128 0x1
	.uleb128 .LEHB57-.LFB7096
	.uleb128 .LEHE57-.LEHB57
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB58-.LFB7096
	.uleb128 .LEHE58-.LEHB58
	.uleb128 .L1101-.LFB7096
	.uleb128 0
	.uleb128 .LEHB59-.LFB7096
	.uleb128 .LEHE59-.LEHB59
	.uleb128 0
	.uleb128 0
.LLSDACSE7096:
	.byte	0x1
	.byte	0
	.align 4
	.long	0

.LLSDATT7096:
	.section	.text._ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_,"axG",@progbits,_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_,comdat
	.size	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_, .-_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
	.section	.rodata._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7replaceEmmPKcm.str1.1,"aMS",@progbits,1
.LC8:
	.string	"basic_string::replace"
	.section	.rodata._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7replaceEmmPKcm.str1.8,"aMS",@progbits,1
	.align 8
.LC9:
	.string	"%s: __pos (which is %zu) > this->size() (which is %zu)"
	.section	.rodata._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7replaceEmmPKcm.str1.1
.LC10:
	.string	"basic_string::_M_replace"
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7replaceEmmPKcm,"axG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7replaceEmmPKcm,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7replaceEmmPKcm
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7replaceEmmPKcm, @function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7replaceEmmPKcm:
.LFB7206:
	.cfi_startproc
	endbr64
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	movq	%rcx, %r13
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
	movq	8(%rdi), %rcx
	movq	%rcx, %r9
	subq	%rsi, %r9
	cmpq	%r9, %rdx
	cmova	%r9, %rdx
	cmpq	%rsi, %rcx
	jb	.L1157
	movabsq	$9223372036854775807, %rax
	subq	%rcx, %rax
	addq	%rdx, %rax
	cmpq	%r8, %rax
	jb	.L1158
	movq	(%rdi), %rax
	movq	%rdi, %rbx
	leaq	(%r8,%rcx), %r12
	leaq	16(%rdi), %rdi
	subq	%rdx, %r12
	cmpq	%rdi, %rax
	je	.L1146
	movq	16(%rbx), %rdi
.L1138:
	cmpq	%r12, %rdi
	jb	.L1139
	leaq	(%rax,%rsi), %rbp
	subq	%rdx, %r9
	cmpq	%rax, %r13
	jnb	.L1159
.L1140:
	testq	%r9, %r9
	je	.L1142
	cmpq	%rdx, %r8
	je	.L1142
	leaq	0(%rbp,%rdx), %rsi
	leaq	0(%rbp,%r8), %rdi
	cmpq	$1, %r9
	je	.L1160
	movq	%r9, %rdx
	movq	%r8, 8(%rsp)
	call	memmove@PLT
	movq	8(%rsp), %r8
.L1142:
	testq	%r8, %r8
	je	.L1144
.L1162:
	cmpq	$1, %r8
	je	.L1161
	movq	%r8, %rdx
	movq	%r13, %rsi
	movq	%rbp, %rdi
	call	memcpy@PLT
.L1144:
	movq	(%rbx), %rax
	movq	%r12, 8(%rbx)
	movb	$0, (%rax,%r12)
	addq	$24, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	movq	%rbx, %rax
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
.L1159:
	.cfi_restore_state
	addq	%rcx, %rax
	cmpq	%r13, %rax
	jb	.L1140
	movq	%r13, %rcx
	movq	%rbp, %rsi
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE15_M_replace_coldEPcmPKcmm@PLT
	jmp	.L1144
	.p2align 4,,10
	.p2align 3
.L1139:
	movq	%r13, %rcx
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEmmPKcm
	jmp	.L1144
	.p2align 4,,10
	.p2align 3
.L1146:
	movl	$15, %edi
	jmp	.L1138
	.p2align 4,,10
	.p2align 3
.L1160:
	movzbl	(%rsi), %eax
	movb	%al, (%rdi)
	testq	%r8, %r8
	je	.L1144
	jmp	.L1162
	.p2align 4,,10
	.p2align 3
.L1161:
	movzbl	0(%r13), %eax
	movb	%al, 0(%rbp)
	jmp	.L1144
.L1157:
	movq	%rsi, %rdx
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	leaq	.LC8(%rip), %rsi
	call	_ZSt24__throw_out_of_range_fmtPKcz@PLT
.L1158:
	leaq	.LC10(%rip), %rdi
	call	_ZSt20__throw_length_errorPKc@PLT
	.cfi_endproc
.LFE7206:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7replaceEmmPKcm, .-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7replaceEmmPKcm
	.section	.rodata.str1.1
.LC11:
	.string	"basic_string::append"
.LC12:
	.string	" "
.LC13:
	.string	" folder"
.LC15:
	.string	" file "
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC14:
	.string	"00010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899"
	.section	.text.unlikely
.LCOLDB31:
	.text
.LHOTB31:
	.p2align 4
	.type	_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE, @function
_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE:
.LFB6000:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA6000
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movl	%esi, %edx
	pxor	%xmm0, %xmm0
	movq	%rdi, %rsi
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	xorl	%ecx, %ecx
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
	subq	$520, %rsp
	.cfi_def_cfa_offset 576
	movq	%rdi, (%rsp)
	leaq	48(%rsp), %r12
	movq	%r12, %rdi
	movq	%fs:40, %rax
	movq	%rax, 504(%rsp)
	xorl	%eax, %eax
	movaps	%xmm0, 80(%rsp)
	movq	$0, 96(%rsp)
.LEHB60:
	call	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorC1ERKNS0_4pathENS_17directory_optionsEPSt10error_code@PLT
.LEHE60:
	pxor	%xmm0, %xmm0
	xorl	%eax, %eax
	movaps	%xmm0, 64(%rsp)
	cmpq	56(%rsp), %rax
	je	.L1422
.L1282:
	movq	%r12, %rdi
	call	_ZNKSt10filesystem7__cxx1128recursive_directory_iteratordeEv@PLT
	movq	(%rsp), %rdx
	movq	%rax, %rsi
	leaq	240(%rsp), %rax
	movq	%rax, %rdi
	movq	%rax, 8(%rsp)
.LEHB61:
	call	_ZNKSt10filesystem7__cxx114path18lexically_relativeERKS1_@PLT
.LEHE61:
	movq	240(%rsp), %r14
	movq	248(%rsp), %rbp
	leaq	224(%rsp), %rbx
	movq	%rbx, 208(%rsp)
	testq	%r14, %r14
	sete	%r13b
	testq	%rbp, %rbp
	setne	%al
	andb	%al, %r13b
	jne	.L1423
	cmpq	$15, %rbp
	ja	.L1424
	cmpq	$1, %rbp
	jne	.L1173
	movzbl	(%r14), %eax
	movb	%al, 224(%rsp)
.L1175:
	movq	%rbx, %rax
.L1174:
	movq	%rbp, 216(%rsp)
	movq	%r12, %rdi
	movb	$0, (%rax,%rbp)
	call	_ZNKSt10filesystem7__cxx1128recursive_directory_iterator5depthEv@PLT
	movslq	%eax, %rsi
	movl	%esi, %eax
	testl	%esi, %esi
	js	.L1425
	xorl	%ecx, %ecx
	cmpl	$9, %esi
	jbe	.L1426
.L1178:
	cmpl	$99, %eax
	jbe	.L1427
	cmpl	$999, %eax
	jbe	.L1428
	cmpl	$9999, %eax
	jbe	.L1429
	movl	%eax, %edx
	movl	$5, %edi
	cmpl	$99999, %eax
	jbe	.L1186
	cmpl	$999999, %eax
	jbe	.L1430
	cmpl	$9999999, %eax
	jbe	.L1332
	cmpl	$99999999, %eax
	jbe	.L1333
	cmpq	$999999999, %rdx
	jbe	.L1334
	movl	$5, %edi
.L1187:
	addl	$5, %edi
.L1186:
	leaq	160(%rsp), %rbp
	leal	(%rdi,%rcx), %edx
	movq	%rbp, 144(%rsp)
.L1180:
	movabsq	$3255307777713450285, %r10
	movl	%edx, %r9d
	movq	%rbp, %rcx
	cmpl	$8, %edx
	jnb	.L1431
.L1189:
	testb	$4, %r9b
	jne	.L1432
.L1192:
	testb	$2, %r9b
	jne	.L1433
.L1193:
	andb	$1, %r9b
	jne	.L1434
.L1194:
	movq	144(%rsp), %rcx
	addq	%rdx, %rcx
.L1179:
	movdqa	.LC20(%rip), %xmm0
	movq	%rdx, 152(%rsp)
	shrq	$63, %rsi
	subl	$1, %edi
	movb	$0, (%rcx)
	movdqa	.LC16(%rip), %xmm1
	movaps	%xmm0, 352(%rsp)
	movdqa	.LC21(%rip), %xmm0
	movdqa	.LC17(%rip), %xmm2
	movdqa	.LC18(%rip), %xmm3
	movdqa	.LC19(%rip), %xmm4
	movaps	%xmm1, 288(%rsp)
	movaps	%xmm0, 368(%rsp)
	movdqa	.LC22(%rip), %xmm0
	addq	144(%rsp), %rsi
	movaps	%xmm2, 304(%rsp)
	movaps	%xmm0, 384(%rsp)
	movdqa	.LC23(%rip), %xmm0
	movaps	%xmm3, 320(%rsp)
	movaps	%xmm0, 400(%rsp)
	movdqa	.LC24(%rip), %xmm0
	movaps	%xmm4, 336(%rsp)
	movaps	%xmm0, 416(%rsp)
	movdqa	.LC25(%rip), %xmm0
	movaps	%xmm0, 432(%rsp)
	movdqa	.LC26(%rip), %xmm0
	movaps	%xmm0, 448(%rsp)
	movdqa	.LC27(%rip), %xmm0
	movaps	%xmm0, 464(%rsp)
	movdqa	.LC28(%rip), %xmm0
	movups	%xmm0, 473(%rsp)
	cmpl	$99, %eax
	jbe	.L1195
	.p2align 4,,10
	.p2align 3
.L1196:
	movl	%eax, %ecx
	movl	%eax, %edx
	imulq	$1374389535, %rcx, %rcx
	shrq	$37, %rcx
	imull	$100, %ecx, %r8d
	subl	%r8d, %edx
	movl	%eax, %r8d
	movl	%ecx, %eax
	movl	%edi, %ecx
	addl	%edx, %edx
	leal	1(%rdx), %r9d
	movzbl	288(%rsp,%r9), %r9d
	movb	%r9b, (%rsi,%rcx)
	movzbl	288(%rsp,%rdx), %edx
	leal	-1(%rdi), %ecx
	subl	$2, %edi
	movb	%dl, (%rsi,%rcx)
	cmpl	$9999, %r8d
	ja	.L1196
.L1195:
	leal	48(%rax), %edx
	cmpl	$9, %eax
	jbe	.L1198
	addl	%eax, %eax
	leal	1(%rax), %edx
	movzbl	288(%rsp,%rdx), %edx
	movb	%dl, 1(%rsi)
	movzbl	288(%rsp,%rax), %edx
.L1198:
	movabsq	$9223372036854775807, %rax
	movb	%dl, (%rsi)
	movq	152(%rsp), %r14
	cmpq	%rax, %r14
	je	.L1435
	movq	144(%rsp), %rax
	leaq	1(%r14), %r15
	cmpq	%rbp, %rax
	je	.L1335
	movq	160(%rsp), %rdx
.L1201:
	cmpq	%r15, %rdx
	jb	.L1202
	movb	$32, (%rax,%r14)
.L1203:
	movq	144(%rsp), %rax
	movq	%r15, 152(%rsp)
	movb	$0, 1(%rax,%r14)
	movq	144(%rsp), %rcx
	leaq	192(%rsp), %r14
	movq	%r14, 176(%rsp)
	cmpq	%rbp, %rcx
	je	.L1436
	movq	152(%rsp), %rsi
	movq	160(%rsp), %rax
	movq	%rcx, 176(%rsp)
	movq	216(%rsp), %r8
	movq	%rbp, 144(%rsp)
	movq	%rax, 192(%rsp)
	movq	208(%rsp), %rdi
	movq	%rsi, 184(%rsp)
	leaq	(%r8,%rsi), %r15
	movq	$0, 152(%rsp)
	movb	$0, 160(%rsp)
	cmpq	%r14, %rcx
	je	.L1205
	cmpq	%r15, %rax
	jnb	.L1211
	cmpq	%rbx, %rdi
	je	.L1337
.L1208:
	movq	224(%rsp), %rdx
.L1212:
	cmpq	%r15, %rdx
	jnb	.L1437
	movabsq	$9223372036854775807, %rdx
	subq	%rsi, %rdx
	cmpq	%r8, %rdx
	jb	.L1209
	cmpq	%r15, %rax
	jnb	.L1326
.L1210:
	leaq	176(%rsp), %rax
	leaq	208(%rsp), %rcx
	xorl	%edx, %edx
	movq	%rcx, 24(%rsp)
	movq	%rdi, %rcx
	movq	%rax, %rdi
	movq	%rax, 16(%rsp)
.LEHB62:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEmmPKcm
.LEHE62:
.L1222:
	movq	176(%rsp), %rax
	movq	%r15, 184(%rsp)
	movb	$0, (%rax,%r15)
	movq	176(%rsp), %rax
	leaq	128(%rsp), %r15
	movq	%r15, 112(%rsp)
	cmpq	%r14, %rax
	je	.L1438
	movq	%rax, 112(%rsp)
	movq	192(%rsp), %rax
	movq	%rax, 128(%rsp)
.L1225:
	movq	184(%rsp), %rax
	movq	%rax, 120(%rsp)
.L1216:
	movq	144(%rsp), %rdi
	cmpq	%rbp, %rdi
	je	.L1226
	movq	160(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1226:
	movq	208(%rsp), %rdi
	cmpq	%rbx, %rdi
	je	.L1227
	movq	224(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1227:
	movq	272(%rsp), %rsi
	testq	%rsi, %rsi
	je	.L1228
	leaq	272(%rsp), %rdi
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE@PLT
.L1228:
	movq	240(%rsp), %rdi
	leaq	256(%rsp), %rax
	movq	%rax, 16(%rsp)
	cmpq	%rax, %rdi
	je	.L1229
	movq	256(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1229:
	movq	%r12, %rdi
	call	_ZNKSt10filesystem7__cxx1128recursive_directory_iteratordeEv@PLT
	movq	%rax, %rdi
	movzbl	40(%rax), %eax
	testb	%al, %al
	jne	.L1419
	leaq	80(%rsp), %rax
	leaq	112(%rsp), %r14
	movq	%rax, 24(%rsp)
.LEHB63:
	call	_ZNSt10filesystem14symlink_statusERKNS_7__cxx114pathE@PLT
.LEHE63:
.L1419:
	cmpb	$3, %al
	sete	%al
	testb	%al, %al
	je	.L1439
	movq	16(%rsp), %rax
	movl	$1852402720, 256(%rsp)
	movl	$5, %r8d
	movb	$107, 260(%rsp)
	movq	%rax, 240(%rsp)
	leaq	256(%rsp), %rax
	movq	$5, 248(%rsp)
	movq	%rax, %rcx
	movb	$0, 261(%rsp)
	movq	%rax, 16(%rsp)
.L1232:
	movabsq	$9223372036854775807, %rax
	movq	120(%rsp), %rsi
	subq	%rsi, %rax
	cmpq	%r8, %rax
	jb	.L1440
	movq	112(%rsp), %rdi
	leaq	(%rsi,%r8), %rbx
	cmpq	%r15, %rdi
	je	.L1339
	movq	128(%rsp), %rax
.L1265:
	cmpq	%rbx, %rax
	jb	.L1266
	testq	%r8, %r8
	je	.L1267
	addq	%rsi, %rdi
	cmpq	$1, %r8
	je	.L1441
	movq	%r8, %rdx
	movq	%rcx, %rsi
	call	memcpy@PLT
	movq	112(%rsp), %rdi
.L1267:
	movq	%rbx, 120(%rsp)
	movq	16(%rsp), %rax
	movb	$0, (%rdi,%rbx)
	movq	240(%rsp), %rdi
	cmpq	%rax, %rdi
	je	.L1269
	movq	256(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1269:
	testb	%r13b, %r13b
	jne	.L1442
	movq	88(%rsp), %rbx
	cmpq	96(%rsp), %rbx
	je	.L1271
.L1461:
	movq	120(%rsp), %rbp
	leaq	16(%rbx), %rdi
	movq	%rdi, (%rbx)
	movq	112(%rsp), %r13
	cmpq	$15, %rbp
	ja	.L1443
	cmpq	$1, %rbp
	je	.L1444
	testq	%rbp, %rbp
	jne	.L1277
.L1279:
	movq	(%rbx), %rax
	movq	%rbp, 8(%rbx)
	movb	$0, (%rax,%rbp)
	addq	$32, 88(%rsp)
.L1280:
	movq	112(%rsp), %rdi
	cmpq	%r15, %rdi
	je	.L1281
	movq	128(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1281:
	movq	%r12, %rdi
.LEHB64:
	call	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorppEv@PLT
.LEHE64:
	movq	72(%rsp), %rax
	cmpq	56(%rsp), %rax
	jne	.L1282
.L1422:
	leaq	64(%rsp), %rdi
	call	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev@PLT
	movq	%r12, %rdi
	call	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev@PLT
	movq	88(%rsp), %rax
	movq	80(%rsp), %rbx
	movq	%rax, 24(%rsp)
	cmpq	%rax, %rbx
	je	.L1315
	movq	24(%rsp), %r14
	movq	%rbx, %rdi
	movq	%r14, %rbp
	movq	%r14, %rsi
	subq	%rbx, %rbp
	movq	%rbp, %rax
	sarq	$5, %rax
	bsrq	%rax, %rdx
	xorq	$63, %rdx
	testq	%rax, %rax
	movl	$64, %eax
	cmovne	%edx, %eax
	movl	$63, %edx
	subl	%eax, %edx
	movslq	%edx, %rdx
	addq	%rdx, %rdx
	call	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEElNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_.isra.0
	cmpq	$512, %rbp
	jle	.L1285
	leaq	512(%rbx), %r12
	movq	%rbx, %rdi
	leaq	528(%rbx), %r15
	movq	%r12, %rsi
	call	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_.isra.0
	leaq	256(%rsp), %rax
	movq	%rax, 16(%rsp)
	cmpq	%r12, %r14
	jne	.L1312
	jmp	.L1287
	.p2align 4,,10
	.p2align 3
.L1447:
	movq	%r13, %rdi
	movq	%rcx, 8(%rsp)
	movq	%rsi, (%rsp)
	call	memcmp@PLT
	movq	(%rsp), %rsi
	movq	8(%rsp), %rcx
	testl	%eax, %eax
	je	.L1299
.L1300:
	testl	%eax, %eax
	js	.L1302
.L1301:
	leaq	16(%rbp), %rax
	cmpq	%rax, %r14
	movq	16(%rsp), %rax
	je	.L1445
	.p2align 4,,10
	.p2align 3
.L1303:
	cmpq	%rax, %r13
	je	.L1304
	movq	%r13, 0(%rbp)
	movq	16(%rbp), %rdx
	movq	%rcx, 8(%rbp)
	movq	256(%rsp), %rax
	movq	%rax, 16(%rbp)
	testq	%r14, %r14
	je	.L1310
	movq	%r14, 240(%rsp)
	movq	%rdx, 256(%rsp)
.L1307:
	movq	$0, 248(%rsp)
	movq	16(%rsp), %rax
	movb	$0, (%r14)
	movq	240(%rsp), %rdi
	cmpq	%rax, %rdi
	je	.L1311
	movq	256(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1311:
	leaq	32(%r15), %rax
	leaq	16(%r15), %r9
	cmpq	%r9, 24(%rsp)
	je	.L1287
	movq	%rax, %r15
.L1312:
	movq	16(%rsp), %rax
	movq	-8(%r15), %rdx
	movq	%r15, %r14
	movq	%rax, 240(%rsp)
	movq	-16(%r15), %rax
	cmpq	%rax, %r15
	je	.L1446
	movq	%rax, 240(%rsp)
	movq	(%r15), %rax
	movq	%rax, 256(%rsp)
.L1289:
	movq	-8(%r15), %rax
	leaq	-32(%r15), %rbx
	movq	%rax, 248(%rsp)
	movq	%r15, -16(%r15)
	movq	$0, -8(%r15)
	movb	$0, (%r15)
	.p2align 4,,10
	.p2align 3
.L1290:
	movq	248(%rsp), %rcx
	movq	-8(%rbx), %r12
	leaq	16(%rbx), %rbp
	movq	240(%rsp), %r13
	movq	-16(%rbx), %rsi
	cmpq	%r12, %rcx
	movq	%r12, %rdx
	cmovbe	%rcx, %rdx
	testq	%rdx, %rdx
	jne	.L1447
.L1299:
	movq	%rcx, %rdx
	movl	$2147483648, %eax
	subq	%r12, %rdx
	cmpq	%rax, %rdx
	jge	.L1301
	movabsq	$-2147483649, %rax
	cmpq	%rax, %rdx
	jle	.L1302
	movl	%edx, %eax
	testl	%edx, %edx
	jne	.L1300
	leaq	16(%rbp), %rax
	cmpq	%rax, %r14
	movq	16(%rsp), %rax
	jne	.L1303
.L1445:
	cmpq	%rax, %r13
	je	.L1304
	movq	%r13, 0(%rbp)
	movq	%rcx, 8(%rbp)
	movq	256(%rsp), %rax
	movq	%rax, 16(%rbp)
.L1310:
	movq	16(%rsp), %rax
	movq	%rax, 240(%rsp)
	leaq	256(%rsp), %rax
	movq	%rax, 16(%rsp)
	movq	%rax, %r14
	jmp	.L1307
	.p2align 4,,10
	.p2align 3
.L1211:
	movabsq	$9223372036854775807, %rax
	subq	%rsi, %rax
	cmpq	%r8, %rax
	jb	.L1209
.L1326:
	testq	%r8, %r8
	je	.L1222
	addq	%rsi, %rcx
	cmpq	$1, %r8
	je	.L1448
	movq	%rdi, %rsi
	movq	%r8, %rdx
	movq	%rcx, %rdi
	call	memcpy@PLT
	jmp	.L1222
	.p2align 4,,10
	.p2align 3
.L1439:
	movq	%r12, %rdi
	call	_ZNKSt10filesystem7__cxx1128recursive_directory_iteratordeEv@PLT
	movzbl	40(%rax), %edx
	testb	%dl, %dl
	je	.L1353
	cmpb	$3, %dl
	je	.L1353
.L1233:
	cmpb	$2, %dl
	je	.L1449
	movq	%r12, %rdi
	call	_ZNKSt10filesystem7__cxx1128recursive_directory_iteratordeEv@PLT
	movq	%rax, %rdi
.LEHB65:
	call	_ZNSt10filesystem9file_sizeERKNS_7__cxx114pathE@PLT
.LEHE65:
	movq	%rax, %r13
	cmpq	$9, %rax
	jbe	.L1450
	cmpq	$99, %rax
	jbe	.L1451
	cmpq	$999, %rax
	jbe	.L1452
	cmpq	$9999, %rax
	jbe	.L1244
	movq	%rax, %rdx
	movl	$1, %esi
	movabsq	$3777893186295716171, %rdi
	jmp	.L1245
	.p2align 4,,10
	.p2align 3
.L1250:
	cmpq	$999999, %rcx
	jbe	.L1453
	cmpq	$9999999, %rcx
	jbe	.L1454
	cmpq	$99999999, %rcx
	jbe	.L1455
.L1245:
	movq	%rdx, %rax
	movq	%rdx, %rcx
	mulq	%rdi
	movl	%esi, %eax
	addl	$4, %esi
	shrq	$11, %rdx
	cmpq	$99999, %rcx
	ja	.L1250
.L1247:
	movq	%rbx, 208(%rsp)
	movl	%esi, %r14d
	cmpl	$15, %esi
	ja	.L1456
	testq	%r14, %r14
	jne	.L1457
	xorl	%eax, %eax
	movb	$0, 224(%rsp)
	leaq	288(%rsp), %rdi
	leaq	.LC14(%rip), %rsi
	movq	%rax, 216(%rsp)
	movl	$201, %ecx
	rep movsb
	orl	$-1, %ecx
.L1327:
	movabsq	$2951479051793528259, %rsi
	.p2align 4,,10
	.p2align 3
.L1255:
	movq	%r13, %rdx
	shrq	$2, %rdx
	movq	%rdx, %rax
	mulq	%rsi
	movq	%r13, %rax
	movq	%rdx, %rdi
	andq	$-4, %rdx
	shrq	$2, %rdi
	addq	%rdi, %rdx
	leaq	(%rdx,%rdx,4), %rdx
	salq	$2, %rdx
	subq	%rdx, %rax
	movq	%r13, %rdx
	movq	%rdi, %r13
	movl	%ecx, %edi
	addq	%rax, %rax
	movzbl	289(%rsp,%rax), %r8d
	movb	%r8b, (%rbx,%rdi)
	movzbl	288(%rsp,%rax), %eax
	leal	-1(%rcx), %edi
	subl	$2, %ecx
	movb	%al, (%rbx,%rdi)
	cmpq	$9999, %rdx
	ja	.L1255
.L1254:
	leal	48(%r13), %eax
	cmpq	$9, %r13
	jbe	.L1257
	addq	%r13, %r13
	movzbl	289(%rsp,%r13), %eax
	movb	%al, 1(%rbx)
	movzbl	288(%rsp,%r13), %eax
.L1257:
	movb	%al, (%rbx)
	leaq	208(%rsp), %rax
	xorl	%edx, %edx
	xorl	%esi, %esi
	movl	$6, %r8d
	leaq	.LC15(%rip), %rcx
	movq	%rax, %rdi
	movq	%rax, 24(%rsp)
.LEHB66:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7replaceEmmPKcm
.LEHE66:
	movq	%rax, %r8
	movq	16(%rsp), %rax
	leaq	16(%r8), %r9
	movq	8(%r8), %rdx
	movq	%rax, 240(%rsp)
	movq	(%r8), %rax
	cmpq	%r9, %rax
	je	.L1458
	movq	%rax, 240(%rsp)
	movq	16(%r8), %rdx
	movq	%rdx, 256(%rsp)
.L1262:
	movq	8(%r8), %rax
	movl	$1, %r13d
	movq	%rax, 248(%rsp)
	movq	%r9, (%r8)
	movb	$0, 16(%r8)
	movq	240(%rsp), %rcx
	movq	$0, 8(%r8)
	movq	248(%rsp), %r8
	jmp	.L1232
	.p2align 4,,10
	.p2align 3
.L1425:
	negl	%eax
	cmpl	$9, %eax
	jbe	.L1177
	movl	$1, %ecx
	jmp	.L1178
	.p2align 4,,10
	.p2align 3
.L1173:
	testq	%rbp, %rbp
	je	.L1175
	movq	%rbx, %rdi
	jmp	.L1172
.L1285:
	movq	24(%rsp), %rsi
	movq	%rbx, %rdi
	call	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_.isra.0
.L1287:
	movq	88(%rsp), %rbp
	movq	80(%rsp), %rbx
	cmpq	%rbx, %rbp
	je	.L1315
	.p2align 4,,10
	.p2align 3
.L1317:
	movq	(%rbx), %rdi
.LEHB67:
	call	puts@PLT
.LEHE67:
	addq	$32, %rbx
	cmpq	%rbx, %rbp
	jne	.L1317
.L1315:
	leaq	80(%rsp), %rdi
	call	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED1Ev
	movq	504(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1412
	addq	$520, %rsp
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
.L1424:
	.cfi_restore_state
	testq	%rbp, %rbp
	js	.L1459
	movq	%rbp, %rdi
	addq	$1, %rdi
	js	.L1460
.LEHB68:
	call	_Znwm@PLT
.LEHE68:
	movq	%rax, 208(%rsp)
	movq	%rax, %rdi
	movq	%rbp, 224(%rsp)
.L1172:
	movq	%rbp, %rdx
	movq	%r14, %rsi
	call	memcpy@PLT
	movq	208(%rsp), %rax
	jmp	.L1174
	.p2align 4,,10
	.p2align 3
.L1202:
	leaq	144(%rsp), %rax
	movl	$1, %r8d
	xorl	%edx, %edx
	movq	%r14, %rsi
	leaq	.LC12(%rip), %rcx
	movq	%rax, %rdi
	movq	%rax, 16(%rsp)
.LEHB69:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEmmPKcm
.LEHE69:
	jmp	.L1203
	.p2align 4,,10
	.p2align 3
.L1442:
	leaq	208(%rsp), %rax
	movq	%rax, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	88(%rsp), %rbx
	cmpq	96(%rsp), %rbx
	jne	.L1461
.L1271:
	leaq	80(%rsp), %rax
	leaq	112(%rsp), %r14
	movq	%rbx, %rsi
	movq	%r14, %rdx
	movq	%rax, %rdi
	movq	%rax, 24(%rsp)
.LEHB70:
	call	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
.LEHE70:
	jmp	.L1280
	.p2align 4,,10
	.p2align 3
.L1266:
	leaq	112(%rsp), %r14
	xorl	%edx, %edx
	movq	%r14, %rdi
.LEHB71:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEmmPKcm
.LEHE71:
	movq	112(%rsp), %rdi
	jmp	.L1267
.L1353:
	movq	%rax, %rdi
.LEHB72:
	call	_ZNSt10filesystem6statusERKNS_7__cxx114pathE@PLT
	movl	%eax, %edx
	jmp	.L1233
.L1434:
	movb	$45, (%rcx)
	jmp	.L1194
.L1433:
	movw	$11565, (%rcx)
	addq	$2, %rcx
	jmp	.L1193
.L1432:
	movl	$757935405, (%rcx)
	addq	$4, %rcx
	jmp	.L1192
.L1431:
	movl	%edx, %r11d
	xorl	%ecx, %ecx
	andl	$-8, %r11d
.L1190:
	movl	%ecx, %r8d
	addl	$8, %ecx
	movq	%r10, 0(%rbp,%r8)
	cmpl	%r11d, %ecx
	jb	.L1190
	movl	%ecx, %ecx
	addq	%rbp, %rcx
	jmp	.L1189
.L1441:
	movzbl	(%rcx), %eax
	movb	%al, (%rdi)
	movq	112(%rsp), %rdi
	jmp	.L1267
.L1456:
	leaq	1(%r14), %rdi
	call	_Znwm@PLT
.LEHE72:
	movq	%rax, 208(%rsp)
	movq	%rax, %rdi
	movq	%r14, 224(%rsp)
.L1242:
	movq	%r14, %rdx
	xorl	%esi, %esi
	call	memset@PLT
.L1253:
	movq	208(%rsp), %rax
	movq	%r14, 216(%rsp)
	leaq	288(%rsp), %rdi
	leaq	.LC14(%rip), %rsi
	movl	$201, %ecx
	movb	$0, (%rax,%r14)
	movl	216(%rsp), %eax
	rep movsb
	movq	208(%rsp), %rbx
	leal	-1(%rax), %ecx
	cmpq	$99, %r13
	ja	.L1327
	jmp	.L1254
	.p2align 4,,10
	.p2align 3
.L1302:
	leaq	32(%rbx), %rax
	cmpq	%rax, %r14
	je	.L1462
	cmpq	%rsi, %rbx
	je	.L1292
	movq	(%rbx), %rax
	movq	32(%rbx), %rdx
	movq	%rsi, 16(%rbx)
	movq	%r12, 24(%rbx)
	movq	%rax, 32(%rbx)
	testq	%r14, %r14
	je	.L1298
	movq	%r14, -16(%rbx)
	movq	%rdx, (%rbx)
.L1295:
	movq	$0, -8(%rbx)
	subq	$32, %rbx
	movb	$0, (%r14)
	movq	16(%rbx), %r14
	jmp	.L1290
	.p2align 4,,10
	.p2align 3
.L1462:
	cmpq	%rsi, %rbx
	je	.L1292
	movq	(%rbx), %rax
	movq	%rsi, 16(%rbx)
	movq	%r12, 24(%rbx)
	movq	%rax, 32(%rbx)
.L1298:
	movq	%rbx, -16(%rbx)
	movq	%rbx, %r14
	jmp	.L1295
	.p2align 4,,10
	.p2align 3
.L1292:
	leaq	-16(%rbx), %rax
	cmpq	%rax, %rbp
	je	.L1341
	testq	%r12, %r12
	je	.L1296
	cmpq	$1, %r12
	je	.L1463
	movq	%r12, %rdx
	movq	%r14, %rdi
	call	memcpy@PLT
	movq	-8(%rbx), %r12
	movq	16(%rbx), %r14
.L1296:
	movq	%r12, 24(%rbx)
	movb	$0, (%r14,%r12)
	movq	-16(%rbx), %r14
	jmp	.L1295
.L1332:
	movl	$7, %edi
	jmp	.L1186
.L1463:
	movzbl	(%rsi), %eax
	movb	%al, (%r14)
	movq	-8(%rbx), %r12
	movq	16(%rbx), %r14
	jmp	.L1296
.L1443:
	testq	%rbp, %rbp
	js	.L1464
	movq	%rbp, %rdi
	addq	$1, %rdi
	js	.L1465
	leaq	80(%rsp), %rax
	leaq	112(%rsp), %r14
	movq	%rax, 24(%rsp)
.LEHB73:
	call	_Znwm@PLT
.LEHE73:
	movq	%rax, (%rbx)
	movq	%rax, %rdi
	movq	%rbp, 16(%rbx)
.L1277:
	movq	%rbp, %rdx
	movq	%r13, %rsi
	call	memcpy@PLT
	jmp	.L1279
.L1444:
	movzbl	0(%r13), %eax
	movb	%al, 16(%rbx)
	jmp	.L1279
.L1333:
	movl	$8, %edi
	jmp	.L1186
.L1437:
	leaq	208(%rsp), %rdi
	leaq	176(%rsp), %rax
	movq	%rsi, %r8
	xorl	%edx, %edx
	xorl	%esi, %esi
	movq	%rdi, 24(%rsp)
	movq	%rax, 16(%rsp)
.LEHB74:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7replaceEmmPKcm
	leaq	128(%rsp), %r15
	leaq	16(%rax), %r8
	movq	8(%rax), %rdx
	movq	%r15, 112(%rsp)
	movq	(%rax), %rcx
	cmpq	%r8, %rcx
	je	.L1466
	movq	%rcx, 112(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 128(%rsp)
.L1215:
	movq	%r8, (%rax)
	movq	176(%rsp), %rdi
	movq	%rdx, 120(%rsp)
	movq	$0, 8(%rax)
	movb	$0, 16(%rax)
	cmpq	%r14, %rdi
	je	.L1216
	movq	192(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
	jmp	.L1216
.L1334:
	movl	$9, %edi
	jmp	.L1186
.L1446:
	movq	16(%rsp), %rdi
	leal	1(%rdx), %ecx
	movq	%r15, %rsi
	rep movsb
	jmp	.L1289
.L1304:
	leaq	240(%rsp), %rax
	cmpq	%rax, %rbp
	je	.L1342
	testq	%rcx, %rcx
	je	.L1308
	cmpq	$1, %rcx
	je	.L1467
	movq	%rcx, %rdx
	movq	%r13, %rsi
	movq	%r14, %rdi
	call	memcpy@PLT
.L1308:
	movq	248(%rsp), %rax
	movq	0(%rbp), %rdx
	movq	%rax, 8(%rbp)
	movb	$0, (%rdx,%rax)
	movq	240(%rsp), %r14
	jmp	.L1307
.L1436:
	movq	152(%rsp), %rax
	xorl	%edx, %edx
	movq	%r14, %rdi
	movq	%rbp, %rsi
	movq	216(%rsp), %r8
	leal	1(%rax), %ecx
	rep movsb
	movq	%rax, 184(%rsp)
	movq	%rax, %rsi
	movq	208(%rsp), %rdi
	movq	%rbp, 144(%rsp)
	leaq	(%r8,%rax), %r15
	movq	%r14, %rcx
	movq	%rdx, 152(%rsp)
	movb	$0, 160(%rsp)
.L1205:
	cmpq	$15, %r15
	jbe	.L1211
	movl	$15, %eax
	cmpq	%rbx, %rdi
	jne	.L1208
	movabsq	$9223372036854775807, %rax
	subq	%rsi, %rax
	cmpq	%r8, %rax
	jnb	.L1210
.L1209:
	movq	504(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1412
	leaq	208(%rsp), %rax
	leaq	.LC11(%rip), %rdi
	movq	%rax, 24(%rsp)
	leaq	176(%rsp), %rax
	movq	%rax, 16(%rsp)
	call	_ZSt20__throw_length_errorPKc@PLT
.LEHE74:
.L1335:
	movl	$15, %edx
	jmp	.L1201
.L1339:
	movl	$15, %eax
	jmp	.L1265
.L1449:
	movq	8(%rsp), %rdi
	leaq	47(%rsp), %rdx
	leaq	.LC13(%rip), %rsi
.LEHB75:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_
.LEHE75:
	movq	248(%rsp), %r8
	movq	240(%rsp), %rcx
	xorl	%r13d, %r13d
	jmp	.L1232
.L1426:
	leaq	160(%rsp), %rbp
	movl	$1, %edi
	movl	$1, %edx
	movb	$45, 160(%rsp)
	movq	%rbp, 144(%rsp)
	leaq	161(%rsp), %rcx
	jmp	.L1179
.L1341:
	movq	%rsi, %r14
	jmp	.L1295
.L1438:
	movq	184(%rsp), %rax
	movq	%r15, %rdi
	movq	%r14, %rsi
	leal	1(%rax), %ecx
	rep movsb
	jmp	.L1225
.L1337:
	movl	$15, %edx
	jmp	.L1212
.L1448:
	movzbl	(%rdi), %eax
	movb	%al, (%rcx)
	jmp	.L1222
.L1457:
	cmpq	$1, %r14
	jne	.L1338
.L1240:
	movb	$0, 224(%rsp)
	movl	$1, %r14d
	jmp	.L1253
.L1453:
	leal	5(%rax), %esi
	jmp	.L1247
.L1454:
	leal	6(%rax), %esi
	jmp	.L1247
.L1455:
	leal	7(%rax), %esi
	jmp	.L1247
.L1458:
	movq	16(%rsp), %rdi
	leal	1(%rdx), %ecx
	movq	%r9, %rsi
	rep movsb
	jmp	.L1262
.L1466:
	leal	1(%rdx), %ecx
	movq	%r15, %rdi
	movq	%r8, %rsi
	rep movsb
	movq	8(%rax), %rdx
	jmp	.L1215
.L1460:
	movq	504(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1412
.LEHB76:
	call	_ZSt17__throw_bad_allocv@PLT
.LEHE76:
.L1467:
	movzbl	0(%r13), %eax
	movb	%al, (%r14)
	jmp	.L1308
.L1427:
	leaq	160(%rsp), %rbp
	leal	2(%rcx), %edx
	movl	$2, %edi
	movq	%rbp, 144(%rsp)
	jmp	.L1180
.L1429:
	leaq	160(%rsp), %rbp
	leal	4(%rcx), %edx
	movl	$4, %edi
	movq	%rbp, 144(%rsp)
	jmp	.L1180
.L1428:
	leaq	160(%rsp), %rbp
	leal	3(%rcx), %edx
	movl	$3, %edi
	movq	%rbp, 144(%rsp)
	jmp	.L1180
.L1465:
	movq	504(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1412
	leaq	80(%rsp), %rax
	leaq	112(%rsp), %r14
	movq	%rax, 24(%rsp)
.LEHB77:
	call	_ZSt17__throw_bad_allocv@PLT
.L1342:
	movq	%r13, %r14
	jmp	.L1307
.L1338:
	movq	%rbx, %rdi
	jmp	.L1242
.L1177:
	leaq	160(%rsp), %rbp
	movl	$1, %edi
	movl	$2, %edx
	movq	%rbp, 144(%rsp)
	jmp	.L1180
.L1244:
	movq	%rbx, 208(%rsp)
	movl	$4, %r14d
	leaq	224(%rsp), %rdi
	jmp	.L1242
.L1452:
	movq	%rbx, 208(%rsp)
	movl	$3, %r14d
	leaq	224(%rsp), %rdi
	jmp	.L1242
.L1451:
	movq	%rbx, 208(%rsp)
	movl	$2, %r14d
	leaq	224(%rsp), %rdi
	jmp	.L1242
.L1450:
	movq	%rbx, 208(%rsp)
	jmp	.L1240
.L1430:
	movl	$1, %edi
	jmp	.L1187
.L1464:
	movq	504(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1412
	leaq	80(%rsp), %rax
	leaq	.LC5(%rip), %rdi
	movq	%rax, 24(%rsp)
	leaq	112(%rsp), %r14
	call	_ZSt20__throw_length_errorPKc@PLT
.LEHE77:
.L1423:
	movq	504(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1412
	leaq	.LC0(%rip), %rdi
.LEHB78:
	call	_ZSt19__throw_logic_errorPKc@PLT
.L1459:
	movq	504(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1412
	leaq	.LC5(%rip), %rdi
	call	_ZSt20__throw_length_errorPKc@PLT
.LEHE78:
.L1412:
	call	__stack_chk_fail@PLT
.L1440:
	movq	504(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1412
	leaq	.LC11(%rip), %rdi
	leaq	112(%rsp), %r14
.LEHB79:
	call	_ZSt20__throw_length_errorPKc@PLT
.LEHE79:
.L1435:
	movq	504(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1412
	leaq	144(%rsp), %rax
	leaq	.LC11(%rip), %rdi
	movq	%rax, 16(%rsp)
.LEHB80:
	call	_ZSt20__throw_length_errorPKc@PLT
.LEHE80:
.L1348:
	endbr64
	movq	%rax, %rbx
	jmp	.L1323
.L1344:
	endbr64
	movq	%rax, %rbx
	jmp	.L1320
.L1346:
	endbr64
	movq	%rax, %rbx
	jmp	.L1318
.L1350:
	endbr64
	movq	%rax, %rbx
	leaq	80(%rsp), %rax
	movq	%rax, 24(%rsp)
	jmp	.L1324
.L1345:
	endbr64
	movq	%rax, %rbx
	leaq	208(%rsp), %rax
	movq	%rax, 24(%rsp)
	jmp	.L1319
.L1349:
	endbr64
	movq	%rax, %rbx
	leaq	80(%rsp), %rax
	movq	%rax, 24(%rsp)
	jmp	.L1321
.L1347:
	endbr64
	movq	%rax, %rbx
	jmp	.L1322
.L1351:
	endbr64
	movq	%rax, %rbx
	jmp	.L1237
.L1352:
	endbr64
	movq	%rax, %rbx
	jmp	.L1259
	.section	.gcc_except_table
.LLSDA6000:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE6000-.LLSDACSB6000
.LLSDACSB6000:
	.uleb128 .LEHB60-.LFB6000
	.uleb128 .LEHE60-.LEHB60
	.uleb128 .L1350-.LFB6000
	.uleb128 0
	.uleb128 .LEHB61-.LFB6000
	.uleb128 .LEHE61-.LEHB61
	.uleb128 .L1349-.LFB6000
	.uleb128 0
	.uleb128 .LEHB62-.LFB6000
	.uleb128 .LEHE62-.LEHB62
	.uleb128 .L1346-.LFB6000
	.uleb128 0
	.uleb128 .LEHB63-.LFB6000
	.uleb128 .LEHE63-.LEHB63
	.uleb128 .L1348-.LFB6000
	.uleb128 0
	.uleb128 .LEHB64-.LFB6000
	.uleb128 .LEHE64-.LEHB64
	.uleb128 .L1349-.LFB6000
	.uleb128 0
	.uleb128 .LEHB65-.LFB6000
	.uleb128 .LEHE65-.LEHB65
	.uleb128 .L1351-.LFB6000
	.uleb128 0
	.uleb128 .LEHB66-.LFB6000
	.uleb128 .LEHE66-.LEHB66
	.uleb128 .L1352-.LFB6000
	.uleb128 0
	.uleb128 .LEHB67-.LFB6000
	.uleb128 .LEHE67-.LEHB67
	.uleb128 .L1350-.LFB6000
	.uleb128 0
	.uleb128 .LEHB68-.LFB6000
	.uleb128 .LEHE68-.LEHB68
	.uleb128 .L1344-.LFB6000
	.uleb128 0
	.uleb128 .LEHB69-.LFB6000
	.uleb128 .LEHE69-.LEHB69
	.uleb128 .L1345-.LFB6000
	.uleb128 0
	.uleb128 .LEHB70-.LFB6000
	.uleb128 .LEHE70-.LEHB70
	.uleb128 .L1348-.LFB6000
	.uleb128 0
	.uleb128 .LEHB71-.LFB6000
	.uleb128 .LEHE71-.LEHB71
	.uleb128 .L1347-.LFB6000
	.uleb128 0
	.uleb128 .LEHB72-.LFB6000
	.uleb128 .LEHE72-.LEHB72
	.uleb128 .L1351-.LFB6000
	.uleb128 0
	.uleb128 .LEHB73-.LFB6000
	.uleb128 .LEHE73-.LEHB73
	.uleb128 .L1348-.LFB6000
	.uleb128 0
	.uleb128 .LEHB74-.LFB6000
	.uleb128 .LEHE74-.LEHB74
	.uleb128 .L1346-.LFB6000
	.uleb128 0
	.uleb128 .LEHB75-.LFB6000
	.uleb128 .LEHE75-.LEHB75
	.uleb128 .L1351-.LFB6000
	.uleb128 0
	.uleb128 .LEHB76-.LFB6000
	.uleb128 .LEHE76-.LEHB76
	.uleb128 .L1344-.LFB6000
	.uleb128 0
	.uleb128 .LEHB77-.LFB6000
	.uleb128 .LEHE77-.LEHB77
	.uleb128 .L1348-.LFB6000
	.uleb128 0
	.uleb128 .LEHB78-.LFB6000
	.uleb128 .LEHE78-.LEHB78
	.uleb128 .L1344-.LFB6000
	.uleb128 0
	.uleb128 .LEHB79-.LFB6000
	.uleb128 .LEHE79-.LEHB79
	.uleb128 .L1347-.LFB6000
	.uleb128 0
	.uleb128 .LEHB80-.LFB6000
	.uleb128 .LEHE80-.LEHB80
	.uleb128 .L1345-.LFB6000
	.uleb128 0
.LLSDACSE6000:
	.text
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDAC6000
	.type	_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE.cold, @function
_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE.cold:
.LFSB6000:
.L1237:
	.cfi_def_cfa_offset 576
	.cfi_offset 3, -56
	.cfi_offset 6, -48
	.cfi_offset 12, -40
	.cfi_offset 13, -32
	.cfi_offset 14, -24
	.cfi_offset 15, -16
	leaq	112(%rsp), %r14
.L1238:
	leaq	80(%rsp), %rax
	movq	%rax, 24(%rsp)
.L1323:
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1321:
	leaq	64(%rsp), %rdi
	call	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev@PLT
	movq	%r12, %rdi
	call	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev@PLT
.L1324:
	movq	24(%rsp), %rdi
	call	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED1Ev
	movq	504(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1468
	movq	%rbx, %rdi
.LEHB81:
	call	_Unwind_Resume@PLT
.LEHE81:
.L1468:
	call	__stack_chk_fail@PLT
.L1318:
	movq	16(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	leaq	144(%rsp), %rax
	movq	%rax, 16(%rsp)
.L1319:
	movq	16(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	24(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1320:
	leaq	272(%rsp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	8(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	leaq	80(%rsp), %rax
	movq	%rax, 24(%rsp)
	jmp	.L1321
.L1322:
	movq	8(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	testb	%r13b, %r13b
	je	.L1238
	leaq	208(%rsp), %rax
	movq	%rax, 24(%rsp)
.L1260:
	movq	24(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1238
.L1259:
	leaq	112(%rsp), %r14
	jmp	.L1260
	.cfi_endproc
.LFE6000:
	.section	.gcc_except_table
.LLSDAC6000:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSEC6000-.LLSDACSBC6000
.LLSDACSBC6000:
	.uleb128 .LEHB81-.LCOLDB31
	.uleb128 .LEHE81-.LEHB81
	.uleb128 0
	.uleb128 0
.LLSDACSEC6000:
	.section	.text.unlikely
	.text
	.size	_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE, .-_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE
	.section	.text.unlikely
	.size	_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE.cold, .-_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE.cold
.LCOLDE31:
	.text
.LHOTE31:
	.section	.text._ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE,"axG",@progbits,_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE,comdat
	.p2align 4
	.weak	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
	.type	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE, @function
_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE:
.LFB6670:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA6670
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
	subq	$520, %rsp
	.cfi_def_cfa_offset 576
	movq	(%rsi), %rbp
	movq	8(%rsi), %rbx
	movq	%rdi, 8(%rsp)
	leaq	80(%rsp), %r15
	movq	.LC32(%rip), %xmm1
	movhps	.LC33(%rip), %xmm1
	movq	%fs:40, %rax
	movq	%rax, 504(%rsp)
	xorl	%eax, %eax
	movq	%r15, 64(%rsp)
	movaps	%xmm1, 16(%rsp)
	testq	%rbp, %rbp
	jne	.L1470
	testq	%rbx, %rbx
	jne	.L1554
.L1470:
	cmpq	$15, %rbx
	ja	.L1555
	cmpq	$1, %rbx
	jne	.L1478
	movzbl	0(%rbp), %eax
	movb	%al, 80(%rsp)
.L1480:
	movq	%r15, %rax
.L1479:
	movq	%rbx, 72(%rsp)
	leaq	240(%rsp), %r14
	leaq	128(%rsp), %r12
	movb	$0, (%rax,%rbx)
	movq	%r14, %rdi
	call	_ZNSt8ios_baseC2Ev@PLT
	leaq	16+_ZTVSt9basic_iosIcSt11char_traitsIcEE(%rip), %rax
	pxor	%xmm0, %xmm0
	xorl	%esi, %esi
	movq	%rax, 240(%rsp)
	xorl	%eax, %eax
	movw	%ax, 464(%rsp)
	movq	8+_ZTTNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEEE(%rip), %rax
	movups	%xmm0, 472(%rsp)
	movups	%xmm0, 488(%rsp)
	movq	-24(%rax), %rdi
	movq	%rax, 128(%rsp)
	movq	16+_ZTTNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEEE(%rip), %rax
	movq	$0, 456(%rsp)
	addq	%r12, %rdi
	movq	%rax, (%rdi)
.LEHB82:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E@PLT
.LEHE82:
	leaq	64+_ZTVNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEEE(%rip), %rax
	movdqa	16(%rsp), %xmm2
	pxor	%xmm0, %xmm0
	movq	%rax, 240(%rsp)
	leaq	192(%rsp), %rax
	movq	%rax, %rdi
	movq	%rax, 32(%rsp)
	movaps	%xmm2, 128(%rsp)
	movaps	%xmm0, 144(%rsp)
	movaps	%xmm0, 160(%rsp)
	movaps	%xmm0, 176(%rsp)
	call	_ZNSt6localeC1Ev@PLT
	leaq	16+_ZTVNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEEE(%rip), %rax
	movq	%r14, %rdi
	leaq	136(%rsp), %rsi
	movq	%rax, 136(%rsp)
	leaq	224(%rsp), %rax
	movl	$16, 200(%rsp)
	movq	%rax, 40(%rsp)
	movq	%rax, 208(%rsp)
	movq	$0, 216(%rsp)
	movb	$0, 224(%rsp)
.LEHB83:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E@PLT
.LEHE83:
	movq	128(%rsp), %rax
	movb	$34, 60(%rsp)
	movq	-24(%rax), %rax
	cmpq	$0, 144(%rsp,%rax)
	je	.L1486
	leaq	60(%rsp), %rsi
	movl	$1, %edx
	movq	%r12, %rdi
.LEHB84:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
.L1487:
	movq	64(%rsp), %rbp
	movq	72(%rsp), %r13
	leaq	61(%rsp), %rax
	movq	%rax, 16(%rsp)
	addq	%rbp, %r13
	cmpq	%r13, %rbp
	jne	.L1497
	jmp	.L1498
	.p2align 4,,10
	.p2align 3
.L1556:
	leaq	62(%rsp), %rsi
	movl	$1, %edx
	movq	%r12, %rdi
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	addq	$1, %rbp
	cmpq	%rbp, %r13
	je	.L1498
.L1497:
	movq	128(%rsp), %rax
	movzbl	0(%rbp), %ebx
	movq	-24(%rax), %rdx
	movq	144(%rsp,%rdx), %rdx
	cmpb	$92, %bl
	je	.L1531
	cmpb	$34, %bl
	je	.L1531
.L1491:
	movq	-24(%rax), %rax
	movb	%bl, 62(%rsp)
	cmpq	$0, 144(%rsp,%rax)
	jne	.L1556
	movsbl	%bl, %esi
	movq	%r12, %rdi
	call	_ZNSo3putEc@PLT
	addq	$1, %rbp
	cmpq	%rbp, %r13
	jne	.L1497
.L1498:
	movq	128(%rsp), %rax
	movb	$34, 63(%rsp)
	movq	-24(%rax), %rax
	cmpq	$0, 144(%rsp,%rax)
	je	.L1557
	leaq	63(%rsp), %rsi
	movl	$1, %edx
	movq	%r12, %rdi
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
.LEHE84:
.L1499:
	movq	176(%rsp), %r8
	leaq	112(%rsp), %rbx
	movb	$0, 112(%rsp)
	movq	%rbx, 96(%rsp)
	movq	$0, 104(%rsp)
	testq	%r8, %r8
	je	.L1500
	movq	160(%rsp), %rax
	movq	%r8, %rdx
	leaq	96(%rsp), %rbp
	movq	168(%rsp), %rcx
	movq	%rbp, %rdi
	cmpq	%r8, %rax
	cmovnb	%rax, %r8
	testq	%rax, %rax
	cmove	%rdx, %r8
	xorl	%edx, %edx
	xorl	%esi, %esi
	subq	%rcx, %r8
.LEHB85:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7replaceEmmPKcm
.LEHE85:
.L1502:
	movq	104(%rsp), %rdx
	movq	96(%rsp), %rsi
	movq	8(%rsp), %rdi
.LEHB86:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
.LEHE86:
	movq	.LC32(%rip), %xmm0
	movq	96(%rsp), %rdi
	movhps	.LC34(%rip), %xmm0
	cmpq	%rbx, %rdi
	je	.L1516
	movq	112(%rsp), %rax
	movaps	%xmm0, 16(%rsp)
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
	movdqa	16(%rsp), %xmm0
.L1516:
	leaq	64+_ZTVNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEEE(%rip), %rax
	movq	208(%rsp), %rdi
	movaps	%xmm0, 128(%rsp)
	movq	%rax, 240(%rsp)
	movq	40(%rsp), %rax
	cmpq	%rax, %rdi
	je	.L1517
	movq	224(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1517:
	movq	32(%rsp), %rdi
	leaq	16+_ZTVSt15basic_streambufIcSt11char_traitsIcEE(%rip), %rax
	movq	%rax, 136(%rsp)
	call	_ZNSt6localeD1Ev@PLT
	movq	8+_ZTTNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEEE(%rip), %rax
	movq	16+_ZTTNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEEE(%rip), %rcx
	movq	%r14, %rdi
	movq	%rax, 128(%rsp)
	movq	-24(%rax), %rax
	movq	%rcx, 128(%rsp,%rax)
	leaq	16+_ZTVSt9basic_iosIcSt11char_traitsIcEE(%rip), %rax
	movq	%rax, 240(%rsp)
	call	_ZNSt8ios_baseD2Ev@PLT
	movq	64(%rsp), %rdi
	cmpq	%r15, %rdi
	je	.L1518
	movq	80(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1518:
	movq	504(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1550
	movq	8(%rsp), %rax
	addq	$520, %rsp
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
.L1478:
	.cfi_restore_state
	testq	%rbx, %rbx
	je	.L1480
	movq	%r15, %rdi
	jmp	.L1477
	.p2align 4,,10
	.p2align 3
.L1531:
	movb	$92, 61(%rsp)
	testq	%rdx, %rdx
	je	.L1493
	movq	16(%rsp), %rsi
	movl	$1, %edx
	movq	%r12, %rdi
.LEHB87:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
.L1552:
	movq	128(%rsp), %rax
	jmp	.L1491
	.p2align 4,,10
	.p2align 3
.L1493:
	movl	$92, %esi
	movq	%r12, %rdi
	call	_ZNSo3putEc@PLT
	jmp	.L1552
	.p2align 4,,10
	.p2align 3
.L1557:
	movl	$34, %esi
	movq	%r12, %rdi
	call	_ZNSo3putEc@PLT
	jmp	.L1499
	.p2align 4,,10
	.p2align 3
.L1486:
	movl	$34, %esi
	movq	%r12, %rdi
	call	_ZNSo3putEc@PLT
.LEHE87:
	jmp	.L1487
	.p2align 4,,10
	.p2align 3
.L1555:
	testq	%rbx, %rbx
	js	.L1558
	movq	%rbx, %rdi
	addq	$1, %rdi
	js	.L1559
.LEHB88:
	call	_Znwm@PLT
.LEHE88:
	movq	%rbx, 80(%rsp)
	movq	%rax, 64(%rsp)
	movq	%rax, %rdi
.L1477:
	movq	%rbx, %rdx
	movq	%rbp, %rsi
	call	memcpy@PLT
	movq	64(%rsp), %rax
	jmp	.L1479
	.p2align 4,,10
	.p2align 3
.L1500:
	movq	216(%rsp), %r13
	cmpq	$15, %r13
	ja	.L1560
	testq	%r13, %r13
	jne	.L1510
.L1512:
	movq	%rbx, %rax
.L1511:
	movq	%r13, 104(%rsp)
	movb	$0, (%rax,%r13)
	jmp	.L1502
.L1560:
	testq	%r13, %r13
	js	.L1561
	cmpq	$29, %r13
	ja	.L1562
	movq	$30, 16(%rsp)
	movl	$31, %edi
.L1506:
	leaq	96(%rsp), %rbp
.LEHB89:
	call	_Znwm@PLT
.LEHE89:
	movq	96(%rsp), %rdi
	movq	%rax, %rbp
	cmpq	%rbx, %rdi
	je	.L1508
	movq	112(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1508:
	movq	16(%rsp), %rax
	movq	%rbp, 96(%rsp)
	movq	208(%rsp), %rsi
	movq	%rax, 112(%rsp)
.L1509:
	movq	%r13, %rdx
	movq	%rbp, %rdi
	call	memcpy@PLT
	movq	96(%rsp), %rax
	jmp	.L1511
.L1559:
	movq	504(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1550
.LEHB90:
	call	_ZSt17__throw_bad_allocv@PLT
.LEHE90:
.L1562:
	movq	%r13, %rdi
	movq	%r13, 16(%rsp)
	addq	$1, %rdi
	jns	.L1506
	movq	504(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1550
	leaq	96(%rsp), %rbp
.LEHB91:
	call	_ZSt17__throw_bad_allocv@PLT
.L1510:
	movq	208(%rsp), %rsi
	cmpq	$1, %r13
	jne	.L1525
	movzbl	(%rsi), %eax
	movb	%al, 112(%rsp)
	jmp	.L1512
.L1525:
	movq	%rbx, %rbp
	jmp	.L1509
.L1561:
	movq	504(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1550
	leaq	.LC5(%rip), %rdi
	leaq	96(%rsp), %rbp
	call	_ZSt20__throw_length_errorPKc@PLT
.LEHE91:
.L1554:
	movq	504(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1550
	leaq	.LC0(%rip), %rdi
.LEHB92:
	call	_ZSt19__throw_logic_errorPKc@PLT
.L1558:
	movq	504(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L1550
	leaq	.LC5(%rip), %rdi
	call	_ZSt20__throw_length_errorPKc@PLT
.L1520:
	leaq	96(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1515:
	movq	%r12, %rdi
	call	_ZNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEED1Ev@PLT
.L1485:
	leaq	64(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	504(%rsp), %rax
	subq	%fs:40, %rax
	je	.L1521
.L1550:
	call	__stack_chk_fail@PLT
.L1527:
	endbr64
	movq	%rax, %rbx
	jmp	.L1520
.L1529:
	endbr64
	movq	%rax, %rbx
	jmp	.L1482
.L1528:
	endbr64
	movq	%rax, %rbx
	jmp	.L1484
.L1526:
	endbr64
	movq	%rax, %rbx
	jmp	.L1515
.L1530:
	endbr64
	movq	%rax, %rbx
	jmp	.L1514
.L1482:
	leaq	16+_ZTVNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEEE(%rip), %rax
	movq	208(%rsp), %rdi
	movq	%rax, 136(%rsp)
	movq	40(%rsp), %rax
	cmpq	%rax, %rdi
	je	.L1483
	movq	224(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1483:
	movq	32(%rsp), %rdi
	leaq	16+_ZTVSt15basic_streambufIcSt11char_traitsIcEE(%rip), %rax
	movq	%rax, 136(%rsp)
	call	_ZNSt6localeD1Ev@PLT
	movq	8+_ZTTNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEEE(%rip), %rax
	movq	16+_ZTTNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEEE(%rip), %rcx
	movq	%rax, 128(%rsp)
	movq	-24(%rax), %rax
	movq	%rcx, 128(%rsp,%rax)
.L1484:
	leaq	16+_ZTVSt9basic_iosIcSt11char_traitsIcEE(%rip), %rax
	movq	%r14, %rdi
	movq	%rax, 240(%rsp)
	call	_ZNSt8ios_baseD2Ev@PLT
	jmp	.L1485
.L1521:
	movq	%rbx, %rdi
	call	_Unwind_Resume@PLT
.LEHE92:
.L1514:
	movq	%rbp, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1515
	.cfi_endproc
.LFE6670:
	.section	.gcc_except_table
.LLSDA6670:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE6670-.LLSDACSB6670
.LLSDACSB6670:
	.uleb128 .LEHB82-.LFB6670
	.uleb128 .LEHE82-.LEHB82
	.uleb128 .L1528-.LFB6670
	.uleb128 0
	.uleb128 .LEHB83-.LFB6670
	.uleb128 .LEHE83-.LEHB83
	.uleb128 .L1529-.LFB6670
	.uleb128 0
	.uleb128 .LEHB84-.LFB6670
	.uleb128 .LEHE84-.LEHB84
	.uleb128 .L1526-.LFB6670
	.uleb128 0
	.uleb128 .LEHB85-.LFB6670
	.uleb128 .LEHE85-.LEHB85
	.uleb128 .L1530-.LFB6670
	.uleb128 0
	.uleb128 .LEHB86-.LFB6670
	.uleb128 .LEHE86-.LEHB86
	.uleb128 .L1527-.LFB6670
	.uleb128 0
	.uleb128 .LEHB87-.LFB6670
	.uleb128 .LEHE87-.LEHB87
	.uleb128 .L1526-.LFB6670
	.uleb128 0
	.uleb128 .LEHB88-.LFB6670
	.uleb128 .LEHE88-.LEHB88
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB89-.LFB6670
	.uleb128 .LEHE89-.LEHB89
	.uleb128 .L1530-.LFB6670
	.uleb128 0
	.uleb128 .LEHB90-.LFB6670
	.uleb128 .LEHE90-.LEHB90
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB91-.LFB6670
	.uleb128 .LEHE91-.LEHB91
	.uleb128 .L1530-.LFB6670
	.uleb128 0
	.uleb128 .LEHB92-.LFB6670
	.uleb128 .LEHE92-.LEHB92
	.uleb128 0
	.uleb128 0
.LLSDACSE6670:
	.section	.text._ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE,"axG",@progbits,_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE,comdat
	.size	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE, .-_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
	.section	.rodata.str1.1
.LC35:
	.string	"a/b/../c/d"
.LC36:
	.string	"\n"
.LC37:
	.string	"x/../y"
.LC38:
	.string	"hello"
.LC39:
	.string	"one.txt"
.LC40:
	.string	"twotwo"
.LC41:
	.string	"a/two.txt"
.LC42:
	.string	""
.LC43:
	.string	"a/c/three"
.LC44:
	.string	"link"
.LC45:
	.string	"way"
.LC46:
	.string	"a"
.LC47:
	.string	"broken"
.LC48:
	.string	"nowhere"
.LC49:
	.string	"a/same"
.LC50:
	.string	"."
.LC51:
	.string	"-- following"
.LC52:
	.string	"%d %d %d %d\n"
.LC53:
	.string	"a/c/d"
.LC54:
	.string	"way/two.txt"
.LC55:
	.string	"%ju %ju %d %d %d\n"
.LC56:
	.string	"way/."
.LC57:
	.string	"none"
.LC58:
	.string	"way/c/../new/./x"
.LC59:
	.string	"a/c"
.LC60:
	.string	"size of a folder"
.LC61:
	.string	"size of nothing"
.LC62:
	.string	"one.txt/x"
.LC63:
	.string	"folder in a file"
.LC64:
	.string	"remove full"
.LC65:
	.string	"open nothing"
.LC66:
	.string	"read no link"
.LC67:
	.string	"other"
.LC68:
	.string	"nothing thrown"
.LC69:
	.string	"%s | %s | %s | %d\n"
.LC70:
	.string	"no/where"
.LC71:
	.string	"copy.txt"
.LC72:
	.string	"flat"
.LC73:
	.string	"deep"
.LC74:
	.string	"deep/link"
.LC75:
	.string	"deep/c"
.LC76:
	.string	"-- flat"
.LC77:
	.string	"-- deep"
.LC78:
	.string	"flat/moved"
.LC79:
	.string	"flat/same"
.LC80:
	.string	"%zu %s %s\n"
.LC81:
	.string	"%o\n"
.LC83:
	.string	"b"
.LC84:
	.string	"/"
.LC85:
	.string	"a//b/../c.tar.gz"
.LC86:
	.string	"/x/y"
.LC87:
	.string	"/x/z/w"
	.section	.text.unlikely
.LCOLDB89:
	.section	.text.startup,"ax",@progbits
.LHOTB89:
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB6038:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA6038
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r15
	pushq	%r14
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	leaq	-144(%rbp), %r15
	pushq	%r13
	movq	%r15, %rdi
	pushq	%r12
	pushq	%rbx
	subq	$888, %rsp
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 3, -56
	movq	%fs:40, %rax
	movq	%rax, -56(%rbp)
	xorl	%eax, %eax
	leaq	-160(%rbp), %rax
	movb	$0, -148(%rbp)
	movq	%rax, -176(%rbp)
	movabsq	$7813576438555304300, %rax
	movq	%rax, -160(%rbp)
	movl	$1936876900, -152(%rbp)
	movq	$12, -168(%rbp)
.LEHB93:
	call	_ZNSt10filesystem7__cxx114path5_ListC1Ev@PLT
.LEHE93:
	leaq	-176(%rbp), %rbx
	movq	%rbx, %rdi
.LEHB94:
	call	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv@PLT
.LEHE94:
	leaq	-224(%rbp), %r14
	movq	%r14, %rdi
.LEHB95:
	call	_ZNSt10filesystem19temp_directory_pathB5cxx11Ev@PLT
.LEHE95:
	leaq	-656(%rbp), %r13
	movq	%rbx, %rdx
	movq	%r14, %rsi
	movq	%r13, %rdi
	movq	%r13, -880(%rbp)
.LEHB96:
	call	_ZNSt10filesystem7__cxx11dvERKNS0_4pathES3_
.LEHE96:
	leaq	-192(%rbp), %r12
	movq	%r12, %rdi
	movq	%r12, -792(%rbp)
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movl	$0, -784(%rbp)
	call	_ZNSt3_V215system_categoryEv@PLT
	movq	%r13, %rdi
	movq	%rax, -776(%rbp)
.LEHB97:
	call	_ZNSt10filesystem10remove_allERKNS_7__cxx114pathE@PLT
	movq	%r13, %rdi
	call	_ZNSt10filesystem6existsERKNS_7__cxx114pathE
	movzbl	%al, %esi
	leaq	_ZSt4cout(%rip), %rdi
	call	_ZNSo9_M_insertIbEERSoT_@PLT
	movq	%r13, %rdi
	movq	%rax, -800(%rbp)
	call	_ZNSt10filesystem16create_directoryERKNS_7__cxx114pathE@PLT
	movq	-800(%rbp), %rdi
	movzbl	%al, %esi
	call	_ZNSo9_M_insertIbEERSoT_@PLT
	movq	%r13, %rdi
	movq	%rax, -800(%rbp)
	call	_ZNSt10filesystem16create_directoryERKNS_7__cxx114pathE@PLT
	movq	-800(%rbp), %rdi
	movzbl	%al, %esi
	call	_ZNSo9_M_insertIbEERSoT_@PLT
	movl	$2, %edx
	leaq	.LC35(%rip), %rsi
	movq	%r14, %rdi
	movq	%rax, -800(%rbp)
	call	_ZNSt10filesystem7__cxx114pathC1IA11_cS1_EERKT_NS1_6formatE
.LEHE97:
	movq	%r14, %rdx
	movq	%r13, %rsi
	movq	%rbx, %rdi
	movq	%r13, -880(%rbp)
.LEHB98:
	call	_ZNSt10filesystem7__cxx11dvERKNS0_4pathES3_
.LEHE98:
	movq	%rbx, %rdi
.LEHB99:
	call	_ZNSt10filesystem18create_directoriesERKNS_7__cxx114pathE@PLT
	movq	-800(%rbp), %rdi
	movzbl	%al, %esi
	call	_ZNSo9_M_insertIbEERSoT_@PLT
	movq	%rax, %rdi
	leaq	.LC36(%rip), %rsi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
.LEHE99:
	movq	%r15, %rdi
	movq	%r12, %r13
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r12, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-880(%rbp), %rdi
.LEHB100:
	call	_ZNSt10filesystem12current_pathERKNS_7__cxx114pathE@PLT
	leaq	-272(%rbp), %r12
	movq	%r12, %rdi
	movq	%r12, -800(%rbp)
	call	_ZNSt10filesystem12current_pathB5cxx11Ev@PLT
.LEHE100:
	movq	%r12, %rsi
	leaq	_ZSt4cout(%rip), %rdi
.LEHB101:
	call	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
	movl	$2, %edx
	leaq	.LC37(%rip), %rsi
	movq	%r14, %rdi
	movq	%rax, -808(%rbp)
	call	_ZNSt10filesystem7__cxx114pathC1IA7_cS1_EERKT_NS1_6formatE
.LEHE101:
	movq	%r14, %rsi
	movq	%rbx, %rdi
.LEHB102:
	call	_ZNSt10filesystem8absoluteERKNS_7__cxx114pathE@PLT
.LEHE102:
	movq	-808(%rbp), %rdi
	movq	%rbx, %rsi
.LEHB103:
	call	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
	movq	%rax, %rdi
	leaq	.LC36(%rip), %rsi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
.LEHE103:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r13, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	leaq	-240(%rbp), %rax
	movq	%rax, %rdi
	movq	%rax, -824(%rbp)
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r12, %rdi
	movq	%r12, -800(%rbp)
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	leaq	-688(%rbp), %rcx
	leaq	.LC38(%rip), %rsi
	movq	%r14, %rdi
	movq	%rcx, %rdx
	movq	%rcx, -896(%rbp)
	movq	%rcx, %r12
.LEHB104:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_
.LEHE104:
	movl	$2, %edx
	leaq	.LC39(%rip), %rsi
	movq	%rbx, %rdi
.LEHB105:
	call	_ZNSt10filesystem7__cxx114pathC1IA8_cS1_EERKT_NS1_6formatE
.LEHE105:
	movq	%r14, %rsi
	movq	%rbx, %rdi
.LEHB106:
	call	_ZL3putRKNSt10filesystem7__cxx114pathENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
.LEHE106:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r12, %rdx
	leaq	.LC40(%rip), %rsi
	movq	%r14, %rdi
.LEHB107:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_
.LEHE107:
	movl	$2, %edx
	leaq	.LC41(%rip), %rsi
	movq	%rbx, %rdi
.LEHB108:
	call	_ZNSt10filesystem7__cxx114pathC1IA10_cS1_EERKT_NS1_6formatE
.LEHE108:
	movq	%r14, %rsi
	movq	%rbx, %rdi
.LEHB109:
	call	_ZL3putRKNSt10filesystem7__cxx114pathENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
.LEHE109:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r12, %rdx
	leaq	.LC42(%rip), %rsi
	movq	%r14, %rdi
.LEHB110:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_
.LEHE110:
	leaq	.LC43(%rip), %r12
	movl	$2, %edx
	movq	%rbx, %rdi
	movq	%r12, %rsi
.LEHB111:
	call	_ZNSt10filesystem7__cxx114pathC1IA10_cS1_EERKT_NS1_6formatE
.LEHE111:
	movq	%r14, %rsi
	movq	%rbx, %rdi
.LEHB112:
	call	_ZL3putRKNSt10filesystem7__cxx114pathENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
.LEHE112:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movl	$2, %edx
	leaq	.LC44(%rip), %rsi
	movq	%rbx, %rdi
.LEHB113:
	call	_ZNSt10filesystem7__cxx114pathC1IA5_cS1_EERKT_NS1_6formatE
.LEHE113:
	movl	$2, %edx
	leaq	.LC39(%rip), %rsi
	movq	%r14, %rdi
.LEHB114:
	call	_ZNSt10filesystem7__cxx114pathC1IA8_cS1_EERKT_NS1_6formatE
.LEHE114:
	movq	%rbx, %rsi
	movq	%r14, %rdi
.LEHB115:
	call	_ZNSt10filesystem14create_symlinkERKNS_7__cxx114pathES3_@PLT
.LEHE115:
	movq	%r13, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movl	$2, %edx
	leaq	.LC45(%rip), %rsi
	movq	%rbx, %rdi
.LEHB116:
	call	_ZNSt10filesystem7__cxx114pathC1IA4_cS1_EERKT_NS1_6formatE
.LEHE116:
	movl	$2, %edx
	leaq	.LC46(%rip), %rsi
	movq	%r14, %rdi
.LEHB117:
	call	_ZNSt10filesystem7__cxx114pathC1IA2_cS1_EERKT_NS1_6formatE
.LEHE117:
	movq	%rbx, %rsi
	movq	%r14, %rdi
.LEHB118:
	call	_ZNSt10filesystem24create_directory_symlinkERKNS_7__cxx114pathES3_@PLT
.LEHE118:
	movq	%r13, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movl	$2, %edx
	leaq	.LC47(%rip), %rsi
	movq	%rbx, %rdi
.LEHB119:
	call	_ZNSt10filesystem7__cxx114pathC1IA7_cS1_EERKT_NS1_6formatE
.LEHE119:
	movl	$2, %edx
	leaq	.LC48(%rip), %rsi
	movq	%r14, %rdi
.LEHB120:
	call	_ZNSt10filesystem7__cxx114pathC1IA8_cS1_EERKT_NS1_6formatE
.LEHE120:
	movq	%rbx, %rsi
	movq	%r14, %rdi
.LEHB121:
	call	_ZNSt10filesystem14create_symlinkERKNS_7__cxx114pathES3_@PLT
.LEHE121:
	movq	%r13, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movl	$2, %edx
	leaq	.LC49(%rip), %rsi
	movq	%rbx, %rdi
.LEHB122:
	call	_ZNSt10filesystem7__cxx114pathC1IA7_cS1_EERKT_NS1_6formatE
.LEHE122:
	movl	$2, %edx
	leaq	.LC39(%rip), %rsi
	movq	%r14, %rdi
.LEHB123:
	call	_ZNSt10filesystem7__cxx114pathC1IA8_cS1_EERKT_NS1_6formatE
.LEHE123:
	movq	%rbx, %rsi
	movq	%r14, %rdi
.LEHB124:
	call	_ZNSt10filesystem16create_hard_linkERKNS_7__cxx114pathES3_@PLT
.LEHE124:
	movq	%r13, %rdi
	movq	%r13, -792(%rbp)
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movl	$2, %edx
	leaq	.LC50(%rip), %rsi
	movq	%rbx, %rdi
.LEHB125:
	call	_ZNSt10filesystem7__cxx114pathC1IA2_cS1_EERKT_NS1_6formatE
.LEHE125:
	xorl	%esi, %esi
	movq	%rbx, %rdi
.LEHB126:
	call	_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE
.LEHE126:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	leaq	.LC51(%rip), %rdi
.LEHB127:
	call	puts@PLT
	movl	$2, %edx
	leaq	.LC50(%rip), %rsi
	movq	%rbx, %rdi
	call	_ZNSt10filesystem7__cxx114pathC1IA2_cS1_EERKT_NS1_6formatE
.LEHE127:
	movl	$1, %esi
	movq	%rbx, %rdi
.LEHB128:
	call	_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE
.LEHE128:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movl	$2, %edx
	leaq	.LC46(%rip), %rsi
	movq	%rbx, %rdi
.LEHB129:
	call	_ZNSt10filesystem7__cxx114pathC1IA2_cS1_EERKT_NS1_6formatE
.LEHE129:
	movq	%rbx, %rdi
.LEHB130:
	call	_ZNSt10filesystem6statusERKNS_7__cxx114pathE@PLT
	movl	$2, %edx
	leaq	.LC47(%rip), %rsi
	movq	%r14, %rdi
	movsbl	%al, %r13d
	call	_ZNSt10filesystem7__cxx114pathC1IA7_cS1_EERKT_NS1_6formatE
.LEHE130:
	movq	%r14, %rdi
.LEHB131:
	call	_ZNSt10filesystem6statusERKNS_7__cxx114pathE@PLT
	movq	-800(%rbp), %rdi
	movsbl	%al, %ecx
	movl	$2, %edx
	leaq	.LC44(%rip), %rsi
	movl	%ecx, -816(%rbp)
	call	_ZNSt10filesystem7__cxx114pathC1IA5_cS1_EERKT_NS1_6formatE
.LEHE131:
	movq	-800(%rbp), %rdi
.LEHB132:
	call	_ZNSt10filesystem14symlink_statusERKNS_7__cxx114pathE@PLT
	movsbl	%al, %edx
	leaq	-320(%rbp), %rax
	leaq	.LC44(%rip), %rsi
	movl	%edx, -832(%rbp)
	movq	%rax, %rdi
	movl	$2, %edx
	movq	%rax, -808(%rbp)
	call	_ZNSt10filesystem7__cxx114pathC1IA5_cS1_EERKT_NS1_6formatE
.LEHE132:
	movq	-808(%rbp), %rdi
.LEHB133:
	call	_ZNSt10filesystem6statusERKNS_7__cxx114pathE@PLT
	movl	-816(%rbp), %r8d
	movl	-832(%rbp), %ecx
	movsbl	%al, %edx
	movl	%r13d, %r9d
	leaq	.LC52(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
.LEHE133:
	leaq	-288(%rbp), %rcx
	movq	%rcx, %rdi
	movq	%rcx, -856(%rbp)
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-808(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-824(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-800(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-792(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movl	$2, %edx
	leaq	.LC46(%rip), %rsi
	movq	%rbx, %rdi
.LEHB134:
	call	_ZNSt10filesystem7__cxx114pathC1IA2_cS1_EERKT_NS1_6formatE
.LEHE134:
	movq	%rbx, %rdi
.LEHB135:
	call	_ZNSt10filesystem8is_emptyERKNS_7__cxx114pathE@PLT
	movzbl	%al, %edx
	leaq	.LC53(%rip), %rsi
	movq	%r14, %rdi
	movl	%edx, -832(%rbp)
	movl	$2, %edx
	call	_ZNSt10filesystem7__cxx114pathC1IA6_cS1_EERKT_NS1_6formatE
.LEHE135:
	movq	%r14, %rdi
.LEHB136:
	call	_ZNSt10filesystem8is_emptyERKNS_7__cxx114pathE@PLT
	movq	%r12, %rsi
	movq	-800(%rbp), %r12
	movl	$2, %edx
	movzbl	%al, %r13d
	movq	%r12, %rdi
	call	_ZNSt10filesystem7__cxx114pathC1IA10_cS1_EERKT_NS1_6formatE
.LEHE136:
	movq	%r12, %rdi
	movq	%r12, -800(%rbp)
.LEHB137:
	call	_ZNSt10filesystem8is_emptyERKNS_7__cxx114pathE@PLT
	movq	-808(%rbp), %rdi
	movl	$2, %edx
	leaq	.LC39(%rip), %rsi
	movzbl	%al, %r12d
	call	_ZNSt10filesystem7__cxx114pathC1IA8_cS1_EERKT_NS1_6formatE
.LEHE137:
	movq	-808(%rbp), %rdi
.LEHB138:
	call	_ZNSt10filesystem15hard_link_countERKNS_7__cxx114pathE@PLT
	leaq	-368(%rbp), %rdx
	leaq	.LC54(%rip), %rsi
	movq	%rax, -840(%rbp)
	movq	%rdx, %r11
	movl	$2, %edx
	movq	%r11, %rdi
	movq	%r11, -816(%rbp)
	call	_ZNSt10filesystem7__cxx114pathC1IA12_cS1_EERKT_NS1_6formatE
.LEHE138:
	movq	-816(%rbp), %rdi
.LEHB139:
	call	_ZNSt10filesystem9file_sizeERKNS_7__cxx114pathE@PLT
	movl	-832(%rbp), %esi
	subq	$8, %rsp
	movq	%rax, %rdx
	movl	%r13d, %r9d
	movq	-840(%rbp), %rcx
	movl	%r12d, %r8d
	movl	$2, %edi
	xorl	%eax, %eax
	pushq	%rsi
	leaq	.LC55(%rip), %rsi
	.cfi_escape 0x2e,0x10
	call	__printf_chk@PLT
.LEHE139:
	leaq	-336(%rbp), %rdx
	popq	%rcx
	leaq	-512(%rbp), %r12
	popq	%rsi
	movq	%rdx, %rdi
	movq	%rdx, -872(%rbp)
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-816(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-856(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-808(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-824(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-800(%rbp), %r13
	movq	%r13, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-792(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movl	$2, %edx
	leaq	.LC45(%rip), %rsi
	movq	%r12, %rdi
.LEHB140:
	.cfi_escape 0x2e,0
	call	_ZNSt10filesystem7__cxx114pathC1IA4_cS1_EERKT_NS1_6formatE
.LEHE140:
	leaq	-464(%rbp), %rdx
	movq	%r12, %rsi
	movq	%rdx, %rdi
	movq	%rdx, -864(%rbp)
.LEHB141:
	call	_ZNSt10filesystem12read_symlinkERKNS_7__cxx114pathE@PLT
.LEHE141:
	movq	-864(%rbp), %rsi
	leaq	_ZSt4cout(%rip), %rdi
.LEHB142:
	call	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
	movq	-816(%rbp), %rdi
	movl	$2, %edx
	leaq	.LC49(%rip), %rsi
	movq	%rax, -832(%rbp)
	call	_ZNSt10filesystem7__cxx114pathC1IA7_cS1_EERKT_NS1_6formatE
.LEHE142:
	leaq	-416(%rbp), %rdx
	leaq	.LC44(%rip), %rsi
	movq	%rdx, %r10
	movl	$2, %edx
	movq	%r10, %rdi
	movq	%r10, -848(%rbp)
.LEHB143:
	call	_ZNSt10filesystem7__cxx114pathC1IA5_cS1_EERKT_NS1_6formatE
.LEHE143:
	movq	-816(%rbp), %rsi
	movq	-848(%rbp), %rdi
.LEHB144:
	call	_ZNSt10filesystem10equivalentERKNS_7__cxx114pathES3_@PLT
	movq	-832(%rbp), %rdi
	movzbl	%al, %esi
	call	_ZNSo9_M_insertIbEERSoT_@PLT
	movl	$2, %edx
	leaq	.LC56(%rip), %rsi
	movq	%r13, %rdi
	movq	%rax, -832(%rbp)
	call	_ZNSt10filesystem7__cxx114pathC1IA6_cS1_EERKT_NS1_6formatE
.LEHE144:
	movq	-808(%rbp), %rdi
	movl	$2, %edx
	leaq	.LC46(%rip), %rsi
.LEHB145:
	call	_ZNSt10filesystem7__cxx114pathC1IA2_cS1_EERKT_NS1_6formatE
.LEHE145:
	movq	-808(%rbp), %rdi
	movq	%r13, %rsi
	movq	%r13, -800(%rbp)
.LEHB146:
	call	_ZNSt10filesystem10equivalentERKNS_7__cxx114pathES3_@PLT
	movq	-832(%rbp), %rdi
	movzbl	%al, %esi
	call	_ZNSo9_M_insertIbEERSoT_@PLT
	movl	$2, %edx
	leaq	.LC57(%rip), %rsi
	movq	%rbx, %rdi
	movq	%rax, %r13
	call	_ZNSt10filesystem7__cxx114pathC1IA5_cS1_EERKT_NS1_6formatE
.LEHE146:
	movl	$2, %edx
	leaq	.LC46(%rip), %rsi
	movq	%r14, %rdi
.LEHB147:
	call	_ZNSt10filesystem7__cxx114pathC1IA2_cS1_EERKT_NS1_6formatE
.LEHE147:
	leaq	-784(%rbp), %r11
	movq	%rbx, %rsi
	movq	%r14, %rdi
	movq	%r11, %rdx
	movq	%r11, -832(%rbp)
	call	_ZNSt10filesystem10equivalentERKNS_7__cxx114pathES3_RSt10error_code@PLT
	movq	%r13, %rdi
	movzbl	%al, %esi
.LEHB148:
	call	_ZNSo9_M_insertIbEERSoT_@PLT
	movl	-784(%rbp), %esi
	movq	%rax, %rdi
	call	_ZNSolsEi@PLT
	movq	%rax, %rdi
	leaq	.LC36(%rip), %rsi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
.LEHE148:
	movq	-792(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-856(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-808(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-824(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-800(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	leaq	-384(%rbp), %rax
	movq	%rax, %rdi
	movq	%rax, -928(%rbp)
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-848(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-872(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-816(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	leaq	-432(%rbp), %rax
	movq	%rax, %rdi
	movq	%rax, -920(%rbp)
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-864(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	leaq	-480(%rbp), %rax
	movq	%rax, %rdi
	movq	%rax, -904(%rbp)
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r12, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	leaq	-592(%rbp), %rax
	movq	$13, -600(%rbp)
	movq	%rax, -608(%rbp)
	movabsq	$3327649277718126967, %rax
	movq	%rax, -592(%rbp)
	movabsq	$7308604917632871983, %rax
	movq	%rax, -587(%rbp)
	leaq	-576(%rbp), %rax
	movq	%rax, %rdi
	movb	$0, -579(%rbp)
	movq	%rax, -888(%rbp)
.LEHB149:
	call	_ZNSt10filesystem7__cxx114path5_ListC1Ev@PLT
.LEHE149:
	leaq	-608(%rbp), %rax
	movq	%rax, %rdi
	movq	%rax, -840(%rbp)
.LEHB150:
	call	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv@PLT
.LEHE150:
	leaq	-560(%rbp), %rax
	movq	-840(%rbp), %rsi
	movq	%rax, %rdi
	movq	%rax, %r13
.LEHB151:
	call	_ZNSt10filesystem9canonicalERKNS_7__cxx114pathE@PLT
.LEHE151:
	movq	%r13, %rsi
	leaq	_ZSt4cout(%rip), %rdi
	movq	%r13, -912(%rbp)
.LEHB152:
	call	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
	movl	$2, %edx
	leaq	.LC58(%rip), %rsi
	movq	%r12, %rdi
	movq	%rax, %r13
	call	_ZNSt10filesystem7__cxx114pathC1IA17_cS1_EERKT_NS1_6formatE
.LEHE152:
	movq	-864(%rbp), %rdi
	movq	%r12, %rsi
.LEHB153:
	call	_ZNSt10filesystem16weakly_canonicalERKNS_7__cxx114pathE@PLT
.LEHE153:
	movq	-864(%rbp), %rsi
	movq	%r13, %rdi
.LEHB154:
	call	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
	movq	-816(%rbp), %rdi
	movl	$2, %edx
	leaq	.LC59(%rip), %rsi
	movq	%rax, %r13
	call	_ZNSt10filesystem7__cxx114pathC1IA4_cS1_EERKT_NS1_6formatE
.LEHE154:
	movq	-848(%rbp), %rdi
	movl	$2, %edx
	leaq	.LC54(%rip), %rsi
.LEHB155:
	call	_ZNSt10filesystem7__cxx114pathC1IA12_cS1_EERKT_NS1_6formatE
.LEHE155:
	movq	-816(%rbp), %rdx
	movq	-848(%rbp), %rsi
	movq	-808(%rbp), %rdi
.LEHB156:
	call	_ZNSt10filesystem8relativeERKNS_7__cxx114pathES3_@PLT
.LEHE156:
	movq	-808(%rbp), %rsi
	movq	%r13, %rdi
.LEHB157:
	call	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
	movl	$2, %edx
	leaq	.LC53(%rip), %rsi
	movq	%r14, %rdi
	movq	%rax, %r13
	call	_ZNSt10filesystem7__cxx114pathC1IA6_cS1_EERKT_NS1_6formatE
.LEHE157:
	movq	-800(%rbp), %rdi
	movl	$2, %edx
	leaq	.LC46(%rip), %rsi
.LEHB158:
	call	_ZNSt10filesystem7__cxx114pathC1IA2_cS1_EERKT_NS1_6formatE
.LEHE158:
	movq	-800(%rbp), %rsi
	movq	%r14, %rdx
	movq	%rbx, %rdi
.LEHB159:
	call	_ZNSt10filesystem9proximateERKNS_7__cxx114pathES3_@PLT
.LEHE159:
	movq	%rbx, %rsi
	movq	%r13, %rdi
.LEHB160:
	call	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
	movq	%rax, %rdi
	leaq	.LC36(%rip), %rsi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
.LEHE160:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-824(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-800(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-792(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-856(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-808(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-928(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-848(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-872(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-816(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-920(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-864(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-904(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r12, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	leaq	-528(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-912(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-888(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-840(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movl	$2, %edx
	leaq	.LC46(%rip), %rsi
	movq	%rbx, %rdi
.LEHB161:
	call	_ZNSt10filesystem7__cxx114pathC1IA2_cS1_EERKT_NS1_6formatE
.LEHE161:
	movq	-832(%rbp), %r13
	movq	%rbx, %rdi
	movq	%r13, %rsi
	call	_ZNSt10filesystem9file_sizeERKNS_7__cxx114pathERSt10error_code@PLT
	movq	%r13, %rsi
	leaq	.LC60(%rip), %rdi
.LEHB162:
	call	_ZL4toldPKcRKSt10error_code
.LEHE162:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movl	$2, %edx
	leaq	.LC57(%rip), %rsi
	movq	%rbx, %rdi
.LEHB163:
	call	_ZNSt10filesystem7__cxx114pathC1IA5_cS1_EERKT_NS1_6formatE
.LEHE163:
	movq	%r13, %rsi
	movq	%rbx, %rdi
	call	_ZNSt10filesystem9file_sizeERKNS_7__cxx114pathERSt10error_code@PLT
	movq	%r13, %rsi
	leaq	.LC61(%rip), %rdi
.LEHB164:
	call	_ZL4toldPKcRKSt10error_code
.LEHE164:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movl	$2, %edx
	leaq	.LC62(%rip), %rsi
	movq	%rbx, %rdi
.LEHB165:
	call	_ZNSt10filesystem7__cxx114pathC1IA10_cS1_EERKT_NS1_6formatE
.LEHE165:
	movq	%r13, %rsi
	movq	%rbx, %rdi
.LEHB166:
	call	_ZNSt10filesystem18create_directoriesERKNS_7__cxx114pathERSt10error_code@PLT
	movq	%r13, %rsi
	leaq	.LC63(%rip), %rdi
	call	_ZL4toldPKcRKSt10error_code
.LEHE166:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movl	$2, %edx
	leaq	.LC46(%rip), %rsi
	movq	%rbx, %rdi
.LEHB167:
	call	_ZNSt10filesystem7__cxx114pathC1IA2_cS1_EERKT_NS1_6formatE
.LEHE167:
	movq	%r13, %rsi
	movq	%rbx, %rdi
	call	_ZNSt10filesystem6removeERKNS_7__cxx114pathERSt10error_code@PLT
	movq	%r13, %rsi
	leaq	.LC64(%rip), %rdi
.LEHB168:
	call	_ZL4toldPKcRKSt10error_code
.LEHE168:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movl	$2, %edx
	leaq	.LC57(%rip), %rsi
	movq	%r14, %rdi
.LEHB169:
	call	_ZNSt10filesystem7__cxx114pathC1IA5_cS1_EERKT_NS1_6formatE
.LEHE169:
	movq	%r13, %rsi
	movq	%r14, %rdi
	call	_ZNSt10filesystem6removeERKNS_7__cxx114pathERSt10error_code@PLT
	leaq	_ZSt4cout(%rip), %rdi
	movzbl	%al, %esi
.LEHB170:
	call	_ZNSo9_M_insertIbEERSoT_@PLT
	movl	$2, %edx
	leaq	.LC47(%rip), %rsi
	movq	%rbx, %rdi
	movq	%rax, %r12
	call	_ZNSt10filesystem7__cxx114pathC1IA7_cS1_EERKT_NS1_6formatE
.LEHE170:
	movq	%rbx, %rdi
.LEHB171:
	call	_ZNSt10filesystem6removeERKNS_7__cxx114pathE@PLT
	movzbl	%al, %esi
	movq	%r12, %rdi
	call	_ZNSo9_M_insertIbEERSoT_@PLT
	movq	%rax, %rdi
	leaq	.LC36(%rip), %rsi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
.LEHE171:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-792(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movl	$2, %edx
	leaq	.LC57(%rip), %rsi
	movq	%rbx, %rdi
.LEHB172:
	call	_ZNSt10filesystem7__cxx114pathC1IA5_cS1_EERKT_NS1_6formatE
.LEHE172:
	movq	-896(%rbp), %rdi
	movq	%r13, %rcx
	xorl	%edx, %edx
	movq	%rbx, %rsi
.LEHB173:
	call	_ZNSt10filesystem7__cxx1118directory_iteratorC1ERKNS0_4pathENS_17directory_optionsEPSt10error_code@PLT
.LEHE173:
	movq	%r13, %rsi
	leaq	.LC65(%rip), %rdi
.LEHB174:
	call	_ZL4toldPKcRKSt10error_code
.LEHE174:
	movq	-680(%rbp), %rdi
	testq	%rdi, %rdi
	je	.L1572
	call	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_releaseEv
.L1572:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movl	$2, %edx
	leaq	.LC46(%rip), %rsi
	movq	%r14, %rdi
.LEHB175:
	call	_ZNSt10filesystem7__cxx114pathC1IA2_cS1_EERKT_NS1_6formatE
.LEHE175:
	movq	-832(%rbp), %r12
	movq	%r14, %rsi
	movq	%rbx, %rdi
	movq	%r12, %rdx
.LEHB176:
	call	_ZNSt10filesystem12read_symlinkERKNS_7__cxx114pathERSt10error_code@PLT
.LEHE176:
	movq	%r12, %rsi
	leaq	.LC66(%rip), %rdi
.LEHB177:
	call	_ZL4toldPKcRKSt10error_code
.LEHE177:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-792(%rbp), %r12
	movq	%r12, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movl	$2, %edx
	leaq	.LC67(%rip), %rsi
	movq	%r14, %rdi
.LEHB178:
	call	_ZNSt10filesystem7__cxx114pathC1IA6_cS1_EERKT_NS1_6formatE
.LEHE178:
	movl	$2, %edx
	leaq	.LC57(%rip), %rsi
	movq	%rbx, %rdi
.LEHB179:
	call	_ZNSt10filesystem7__cxx114pathC1IA5_cS1_EERKT_NS1_6formatE
.LEHE179:
	movq	%r14, %rsi
	movq	%rbx, %rdi
.LEHB180:
	call	_ZNSt10filesystem6renameERKNS_7__cxx114pathES3_@PLT
.LEHE180:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r12, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	leaq	.LC68(%rip), %rdi
.LEHB181:
	call	puts@PLT
.LEHE181:
.L1573:
	movl	$2, %edx
	leaq	.LC41(%rip), %rsi
	movq	%r14, %rdi
.LEHB182:
	call	_ZNSt10filesystem7__cxx114pathC1IA10_cS1_EERKT_NS1_6formatE
.LEHE182:
	movl	$2, %edx
	leaq	.LC39(%rip), %rsi
	movq	%rbx, %rdi
.LEHB183:
	call	_ZNSt10filesystem7__cxx114pathC1IA8_cS1_EERKT_NS1_6formatE
.LEHE183:
	xorl	%edx, %edx
	movq	%r14, %rsi
	movq	%rbx, %rdi
.LEHB184:
	call	_ZNSt10filesystem9copy_fileERKNS_7__cxx114pathES3_NS_12copy_optionsE@PLT
.LEHE184:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-792(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	leaq	.LC68(%rip), %rdi
.LEHB185:
	call	puts@PLT
.LEHE185:
.L1580:
	movl	$2, %edx
	leaq	.LC70(%rip), %rsi
	movq	%rbx, %rdi
.LEHB186:
	call	_ZNSt10filesystem7__cxx114pathC1IA9_cS1_EERKT_NS1_6formatE
.LEHE186:
	movq	%rbx, %rdi
.LEHB187:
	call	_ZNSt10filesystem16create_directoryERKNS_7__cxx114pathE@PLT
.LEHE187:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	leaq	.LC68(%rip), %rdi
.LEHB188:
	call	puts@PLT
.LEHE188:
.L1587:
	movl	$2, %edx
	leaq	.LC39(%rip), %rsi
	movq	%rbx, %rdi
.LEHB189:
	call	_ZNSt10filesystem7__cxx114pathC1IA8_cS1_EERKT_NS1_6formatE
.LEHE189:
	movq	-896(%rbp), %rdi
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	movq	%rbx, %rsi
.LEHB190:
	call	_ZNSt10filesystem7__cxx1118directory_iteratorC1ERKNS0_4pathENS_17directory_optionsEPSt10error_code@PLT
.LEHE190:
	movq	-680(%rbp), %rdi
	testq	%rdi, %rdi
	je	.L1593
	call	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_releaseEv
.L1593:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	leaq	.LC68(%rip), %rdi
.LEHB191:
	call	puts@PLT
.LEHE191:
.L1594:
	movl	$2, %edx
	leaq	.LC57(%rip), %rsi
	movq	%rbx, %rdi
.LEHB192:
	call	_ZNSt10filesystem7__cxx114pathC1IA5_cS1_EERKT_NS1_6formatE
.LEHE192:
	movq	%rbx, %rsi
	movq	%r14, %rdi
.LEHB193:
	call	_ZNSt10filesystem9canonicalERKNS_7__cxx114pathE@PLT
.LEHE193:
	movq	-792(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	leaq	.LC68(%rip), %rdi
.LEHB194:
	call	puts@PLT
.LEHE194:
.L1600:
	movl	$2, %edx
	leaq	.LC39(%rip), %rsi
	movq	%r14, %rdi
.LEHB195:
	call	_ZNSt10filesystem7__cxx114pathC1IA8_cS1_EERKT_NS1_6formatE
.LEHE195:
	movl	$2, %edx
	leaq	.LC46(%rip), %rsi
	movq	%rbx, %rdi
.LEHB196:
	call	_ZNSt10filesystem7__cxx114pathC1IA2_cS1_EERKT_NS1_6formatE
.LEHE196:
	xorl	%edx, %edx
	movq	%r14, %rsi
	movq	%rbx, %rdi
.LEHB197:
	call	_ZNSt10filesystem4copyERKNS_7__cxx114pathES3_NS_12copy_optionsE@PLT
.LEHE197:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-792(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	leaq	.LC68(%rip), %rdi
.LEHB198:
	call	puts@PLT
.LEHE198:
.L1606:
	movq	-808(%rbp), %rdi
	movl	$2, %edx
	leaq	.LC71(%rip), %rsi
.LEHB199:
	call	_ZNSt10filesystem7__cxx114pathC1IA9_cS1_EERKT_NS1_6formatE
.LEHE199:
	movq	-816(%rbp), %r12
	movl	$2, %edx
	leaq	.LC39(%rip), %rsi
	movq	%r12, %rdi
.LEHB200:
	call	_ZNSt10filesystem7__cxx114pathC1IA8_cS1_EERKT_NS1_6formatE
.LEHE200:
	movq	-808(%rbp), %rsi
	xorl	%edx, %edx
	movq	%r12, %rdi
	movq	%r12, -816(%rbp)
.LEHB201:
	call	_ZNSt10filesystem9copy_fileERKNS_7__cxx114pathES3_NS_12copy_optionsE@PLT
	movzbl	%al, %esi
	leaq	_ZSt4cout(%rip), %rdi
	call	_ZNSo9_M_insertIbEERSoT_@PLT
	movl	$2, %edx
	leaq	.LC71(%rip), %rsi
	movq	%r14, %rdi
	movq	%rax, %r12
	call	_ZNSt10filesystem7__cxx114pathC1IA9_cS1_EERKT_NS1_6formatE
.LEHE201:
	movq	-800(%rbp), %r13
	movl	$2, %edx
	leaq	.LC41(%rip), %rsi
	movq	%r13, %rdi
.LEHB202:
	call	_ZNSt10filesystem7__cxx114pathC1IA10_cS1_EERKT_NS1_6formatE
.LEHE202:
	movl	$1, %edx
	movq	%r14, %rsi
	movq	%r13, %rdi
.LEHB203:
	call	_ZNSt10filesystem9copy_fileERKNS_7__cxx114pathES3_NS_12copy_optionsE@PLT
	movzbl	%al, %esi
	movq	%r12, %rdi
	call	_ZNSo9_M_insertIbEERSoT_@PLT
	movl	$2, %edx
	leaq	.LC71(%rip), %rsi
	movq	%rbx, %rdi
	movq	%rax, %r12
	call	_ZNSt10filesystem7__cxx114pathC1IA9_cS1_EERKT_NS1_6formatE
.LEHE203:
	movq	-848(%rbp), %rdi
	movq	%rbx, %rsi
.LEHB204:
	call	_ZL3getRKNSt10filesystem7__cxx114pathE
.LEHE204:
	movq	-408(%rbp), %rdx
	movq	-416(%rbp), %rsi
	movq	%r12, %rdi
.LEHB205:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
.LEHE205:
	movq	-848(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-824(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r13, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-792(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-872(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-816(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-856(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-808(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movl	$2, %edx
	leaq	.LC71(%rip), %rsi
	movq	%r14, %rdi
.LEHB206:
	call	_ZNSt10filesystem7__cxx114pathC1IA9_cS1_EERKT_NS1_6formatE
.LEHE206:
	movl	$2, %edx
	leaq	.LC41(%rip), %rsi
	movq	%r13, %rdi
.LEHB207:
	call	_ZNSt10filesystem7__cxx114pathC1IA10_cS1_EERKT_NS1_6formatE
.LEHE207:
	movl	$2, %edx
	movq	%r14, %rsi
	movq	%r13, %rdi
.LEHB208:
	call	_ZNSt10filesystem9copy_fileERKNS_7__cxx114pathES3_NS_12copy_optionsE@PLT
	movzbl	%al, %esi
	leaq	_ZSt4cout(%rip), %rdi
	call	_ZNSo9_M_insertIbEERSoT_@PLT
	movl	$2, %edx
	leaq	.LC71(%rip), %rsi
	movq	%rbx, %rdi
	movq	%rax, %r12
	call	_ZNSt10filesystem7__cxx114pathC1IA9_cS1_EERKT_NS1_6formatE
.LEHE208:
	movq	-808(%rbp), %rdi
	movq	%rbx, %rsi
.LEHB209:
	call	_ZL3getRKNSt10filesystem7__cxx114pathE
.LEHE209:
	movq	-312(%rbp), %rdx
	movq	-320(%rbp), %rsi
	movq	%r12, %rdi
.LEHB210:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	movq	%rax, %rdi
	leaq	.LC36(%rip), %rsi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
.LEHE210:
	movq	-808(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-824(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r13, %rdi
	movq	%r13, -800(%rbp)
	leaq	.LC72(%rip), %r13
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-792(%rbp), %r12
	movq	%r12, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movl	$2, %edx
	movq	%r13, %rsi
	movq	%rbx, %rdi
.LEHB211:
	call	_ZNSt10filesystem7__cxx114pathC1IA5_cS1_EERKT_NS1_6formatE
.LEHE211:
	movl	$2, %edx
	leaq	.LC46(%rip), %rsi
	movq	%r14, %rdi
.LEHB212:
	call	_ZNSt10filesystem7__cxx114pathC1IA2_cS1_EERKT_NS1_6formatE
.LEHE212:
	xorl	%edx, %edx
	movq	%rbx, %rsi
	movq	%r14, %rdi
.LEHB213:
	call	_ZNSt10filesystem4copyERKNS_7__cxx114pathES3_NS_12copy_optionsE@PLT
.LEHE213:
	movq	%r12, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movl	$2, %edx
	leaq	.LC73(%rip), %rsi
	movq	%rbx, %rdi
.LEHB214:
	call	_ZNSt10filesystem7__cxx114pathC1IA5_cS1_EERKT_NS1_6formatE
.LEHE214:
	movl	$2, %edx
	leaq	.LC46(%rip), %rsi
	movq	%r14, %rdi
.LEHB215:
	call	_ZNSt10filesystem7__cxx114pathC1IA2_cS1_EERKT_NS1_6formatE
.LEHE215:
	movl	$8, %edx
	movq	%rbx, %rsi
	movq	%r14, %rdi
.LEHB216:
	call	_ZNSt10filesystem4copyERKNS_7__cxx114pathES3_NS_12copy_optionsE@PLT
.LEHE216:
	movq	%r12, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movl	$2, %edx
	leaq	.LC74(%rip), %rsi
	movq	%rbx, %rdi
.LEHB217:
	call	_ZNSt10filesystem7__cxx114pathC1IA10_cS1_EERKT_NS1_6formatE
.LEHE217:
	movl	$2, %edx
	leaq	.LC44(%rip), %rsi
	movq	%r14, %rdi
.LEHB218:
	call	_ZNSt10filesystem7__cxx114pathC1IA5_cS1_EERKT_NS1_6formatE
.LEHE218:
	movl	$16, %edx
	movq	%rbx, %rsi
	movq	%r14, %rdi
.LEHB219:
	call	_ZNSt10filesystem4copyERKNS_7__cxx114pathES3_NS_12copy_optionsE@PLT
.LEHE219:
	movq	%r12, %rdi
	movq	%r12, -792(%rbp)
	leaq	.LC75(%rip), %r12
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movl	$2, %edx
	movq	%r12, %rsi
	movq	%rbx, %rdi
.LEHB220:
	call	_ZNSt10filesystem7__cxx114pathC1IA7_cS1_EERKT_NS1_6formatE
.LEHE220:
	movl	$2, %edx
	leaq	.LC39(%rip), %rsi
	movq	%r14, %rdi
.LEHB221:
	call	_ZNSt10filesystem7__cxx114pathC1IA8_cS1_EERKT_NS1_6formatE
.LEHE221:
	xorl	%edx, %edx
	movq	%rbx, %rsi
	movq	%r14, %rdi
.LEHB222:
	call	_ZNSt10filesystem4copyERKNS_7__cxx114pathES3_NS_12copy_optionsE@PLT
.LEHE222:
	movq	-792(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	leaq	.LC76(%rip), %rdi
.LEHB223:
	call	puts@PLT
	movl	$2, %edx
	movq	%r13, %rsi
	movq	%rbx, %rdi
	call	_ZNSt10filesystem7__cxx114pathC1IA5_cS1_EERKT_NS1_6formatE
.LEHE223:
	xorl	%esi, %esi
	movq	%rbx, %rdi
.LEHB224:
	call	_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE
.LEHE224:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	leaq	.LC77(%rip), %rdi
.LEHB225:
	call	puts@PLT
	movl	$2, %edx
	leaq	.LC73(%rip), %rsi
	movq	%rbx, %rdi
	call	_ZNSt10filesystem7__cxx114pathC1IA5_cS1_EERKT_NS1_6formatE
.LEHE225:
	xorl	%esi, %esi
	movq	%rbx, %rdi
.LEHB226:
	call	_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE
.LEHE226:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movl	$2, %edx
	leaq	.LC78(%rip), %rsi
	movq	%rbx, %rdi
.LEHB227:
	call	_ZNSt10filesystem7__cxx114pathC1IA11_cS1_EERKT_NS1_6formatE
.LEHE227:
	movl	$2, %edx
	movq	%r12, %rsi
	movq	%r14, %rdi
.LEHB228:
	call	_ZNSt10filesystem7__cxx114pathC1IA7_cS1_EERKT_NS1_6formatE
.LEHE228:
	movq	%rbx, %rsi
	movq	%r14, %rdi
.LEHB229:
	call	_ZNSt10filesystem6renameERKNS_7__cxx114pathES3_@PLT
.LEHE229:
	movq	-792(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movl	$2, %edx
	leaq	.LC71(%rip), %rsi
	movq	%rbx, %rdi
.LEHB230:
	call	_ZNSt10filesystem7__cxx114pathC1IA9_cS1_EERKT_NS1_6formatE
.LEHE230:
	movl	$9, %esi
	movq	%rbx, %rdi
.LEHB231:
	call	_ZNSt10filesystem11resize_fileERKNS_7__cxx114pathEm@PLT
.LEHE231:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movl	$2, %edx
	leaq	.LC39(%rip), %rsi
	movq	%rbx, %rdi
.LEHB232:
	call	_ZNSt10filesystem7__cxx114pathC1IA8_cS1_EERKT_NS1_6formatE
.LEHE232:
	movl	$2, %esi
	movq	%rbx, %rdi
.LEHB233:
	call	_ZNSt10filesystem11resize_fileERKNS_7__cxx114pathEm@PLT
.LEHE233:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movl	$2, %edx
	leaq	.LC79(%rip), %rsi
	movq	%rbx, %rdi
.LEHB234:
	call	_ZNSt10filesystem7__cxx114pathC1IA10_cS1_EERKT_NS1_6formatE
.LEHE234:
	movq	-808(%rbp), %rdi
	movq	%rbx, %rsi
.LEHB235:
	call	_ZL3getRKNSt10filesystem7__cxx114pathE
.LEHE235:
	movl	$2, %edx
	leaq	.LC49(%rip), %rsi
	movq	%r14, %rdi
	movq	-320(%rbp), %r13
.LEHB236:
	call	_ZNSt10filesystem7__cxx114pathC1IA7_cS1_EERKT_NS1_6formatE
.LEHE236:
	movq	-816(%rbp), %rdi
	movq	%r14, %rsi
.LEHB237:
	call	_ZL3getRKNSt10filesystem7__cxx114pathE
.LEHE237:
	movq	-800(%rbp), %rdi
	movl	$2, %edx
	leaq	.LC71(%rip), %rsi
	movq	-368(%rbp), %r12
.LEHB238:
	call	_ZNSt10filesystem7__cxx114pathC1IA9_cS1_EERKT_NS1_6formatE
.LEHE238:
	movq	-800(%rbp), %rsi
	movq	-848(%rbp), %rdi
.LEHB239:
	call	_ZL3getRKNSt10filesystem7__cxx114pathE
.LEHE239:
	movq	-408(%rbp), %rdx
	movq	%r13, %r8
	movq	%r12, %rcx
	xorl	%eax, %eax
	leaq	.LC80(%rip), %rsi
	movl	$2, %edi
.LEHB240:
	call	__printf_chk@PLT
.LEHE240:
	movq	-848(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-824(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-800(%rbp), %r13
	movq	%r13, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-816(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-792(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-808(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movl	$2, %edx
	leaq	.LC71(%rip), %rsi
	movq	%rbx, %rdi
.LEHB241:
	call	_ZNSt10filesystem7__cxx114pathC1IA9_cS1_EERKT_NS1_6formatE
.LEHE241:
	movl	$1, %edx
	movl	$384, %esi
	movq	%rbx, %rdi
.LEHB242:
	call	_ZNSt10filesystem11permissionsERKNS_7__cxx114pathENS_5permsENS_12perm_optionsE@PLT
.LEHE242:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movl	$2, %edx
	leaq	.LC71(%rip), %rsi
	movq	%rbx, %rdi
.LEHB243:
	call	_ZNSt10filesystem7__cxx114pathC1IA9_cS1_EERKT_NS1_6formatE
.LEHE243:
	movl	$2, %edx
	movl	$33, %esi
	movq	%rbx, %rdi
.LEHB244:
	call	_ZNSt10filesystem11permissionsERKNS_7__cxx114pathENS_5permsENS_12perm_optionsE@PLT
.LEHE244:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movl	$2, %edx
	leaq	.LC71(%rip), %rsi
	movq	%rbx, %rdi
.LEHB245:
	call	_ZNSt10filesystem7__cxx114pathC1IA9_cS1_EERKT_NS1_6formatE
.LEHE245:
	movl	$4, %edx
	movl	$128, %esi
	movq	%rbx, %rdi
.LEHB246:
	call	_ZNSt10filesystem11permissionsERKNS_7__cxx114pathENS_5permsENS_12perm_optionsE@PLT
.LEHE246:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movl	$2, %edx
	leaq	.LC71(%rip), %rsi
	movq	%rbx, %rdi
.LEHB247:
	call	_ZNSt10filesystem7__cxx114pathC1IA9_cS1_EERKT_NS1_6formatE
.LEHE247:
	movq	%rbx, %rdi
.LEHB248:
	call	_ZNSt10filesystem6statusERKNS_7__cxx114pathE@PLT
	shrq	$32, %rax
	leaq	.LC81(%rip), %rsi
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
.LEHE248:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movl	$2, %edx
	leaq	.LC71(%rip), %rsi
	movq	%rbx, %rdi
.LEHB249:
	call	_ZNSt10filesystem7__cxx114pathC1IA9_cS1_EERKT_NS1_6formatE
.LEHE249:
	movl	$1, %edx
	movl	$448, %esi
	movq	%rbx, %rdi
.LEHB250:
	call	_ZNSt10filesystem11permissionsERKNS_7__cxx114pathENS_5permsENS_12perm_optionsE@PLT
.LEHE250:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movl	$2, %edx
	leaq	.LC39(%rip), %rsi
	movq	%rbx, %rdi
.LEHB251:
	call	_ZNSt10filesystem7__cxx114pathC1IA8_cS1_EERKT_NS1_6formatE
.LEHE251:
	movabsq	$-4854725999876543211, %rsi
	movq	%rbx, %rdi
.LEHB252:
	call	_ZNSt10filesystem15last_write_timeERKNS_7__cxx114pathENSt6chrono10time_pointINS_12__file_clockENS4_8durationIlSt5ratioILl1ELl1000000000EEEEEE@PLT
.LEHE252:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movl	$2, %edx
	leaq	.LC49(%rip), %rsi
	movq	%r14, %rdi
.LEHB253:
	call	_ZNSt10filesystem7__cxx114pathC1IA7_cS1_EERKT_NS1_6formatE
.LEHE253:
	movq	%r14, %rdi
.LEHB254:
	call	_ZNSt10filesystem15last_write_timeERKNS_7__cxx114pathE@PLT
	movq	%rax, %rdx
	xorl	%esi, %esi
	leaq	_ZSt4cout(%rip), %rdi
	movabsq	$-4854725999876543211, %rax
	cmpq	%rax, %rdx
	sete	%sil
	call	_ZNSo9_M_insertIbEERSoT_@PLT
	movl	$2, %edx
	leaq	.LC71(%rip), %rsi
	movq	%rbx, %rdi
	movq	%rax, %r12
	call	_ZNSt10filesystem7__cxx114pathC1IA9_cS1_EERKT_NS1_6formatE
.LEHE254:
	movq	%rbx, %rdi
.LEHB255:
	call	_ZNSt10filesystem15last_write_timeERKNS_7__cxx114pathE@PLT
	movq	%rax, %rdx
	xorl	%esi, %esi
	movq	%r12, %rdi
	movabsq	$-4854725999876543210, %rax
	cmpq	%rax, %rdx
	setge	%sil
	call	_ZNSo9_M_insertIbEERSoT_@PLT
	movq	%rax, %r12
	call	_ZNSt6chrono3_V212system_clock3nowEv@PLT
	xorl	%esi, %esi
	movq	%r12, %rdi
	movq	%rax, %rdx
	movabsq	$1582938000123456789, %rax
	cmpq	%rax, %rdx
	setg	%sil
	call	_ZNSo9_M_insertIbEERSoT_@PLT
	movq	%rax, %rdi
	leaq	.LC36(%rip), %rsi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
.LEHE255:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-792(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movl	$2, %edx
	leaq	.LC71(%rip), %rsi
	movq	%rbx, %rdi
.LEHB256:
	call	_ZNSt10filesystem7__cxx114pathC1IA9_cS1_EERKT_NS1_6formatE
.LEHE256:
	movabsq	$-7068816000000000000, %rsi
	movq	%rbx, %rdi
.LEHB257:
	call	_ZNSt10filesystem15last_write_timeERKNS_7__cxx114pathENSt6chrono10time_pointINS_12__file_clockENS4_8durationIlSt5ratioILl1ELl1000000000EEEEEE@PLT
.LEHE257:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-816(%rbp), %r12
	movl	$2, %edx
	leaq	.LC71(%rip), %rsi
	movq	%r12, %rdi
.LEHB258:
	call	_ZNSt10filesystem7__cxx114pathC1IA9_cS1_EERKT_NS1_6formatE
.LEHE258:
	movq	%r12, %rdi
	movq	%r12, -816(%rbp)
.LEHB259:
	call	_ZNSt10filesystem15last_write_timeERKNS_7__cxx114pathE@PLT
	movq	%rax, %rdx
	xorl	%esi, %esi
	leaq	_ZSt4cout(%rip), %rdi
	movabsq	$-7068816000000000000, %rax
	cmpq	%rax, %rdx
	sete	%sil
	call	_ZNSo9_M_insertIbEERSoT_@PLT
	movl	$2, %edx
	leaq	.LC71(%rip), %rsi
	movq	%r13, %rdi
	movq	%rax, %r12
	call	_ZNSt10filesystem7__cxx114pathC1IA9_cS1_EERKT_NS1_6formatE
.LEHE259:
	movq	-808(%rbp), %rdi
	movl	$2, %edx
	leaq	.LC39(%rip), %rsi
.LEHB260:
	call	_ZNSt10filesystem7__cxx114pathC1IA8_cS1_EERKT_NS1_6formatE
.LEHE260:
	movq	-808(%rbp), %rdi
	movl	$4, %edx
	movq	%r13, %rsi
.LEHB261:
	call	_ZNSt10filesystem9copy_fileERKNS_7__cxx114pathES3_NS_12copy_optionsE@PLT
	movzbl	%al, %esi
	movq	%r12, %rdi
	call	_ZNSo9_M_insertIbEERSoT_@PLT
	movl	$2, %edx
	leaq	.LC71(%rip), %rsi
	movq	%rbx, %rdi
	movq	%rax, %r12
	call	_ZNSt10filesystem7__cxx114pathC1IA9_cS1_EERKT_NS1_6formatE
.LEHE261:
	movl	$2, %edx
	leaq	.LC39(%rip), %rsi
	movq	%r14, %rdi
.LEHB262:
	call	_ZNSt10filesystem7__cxx114pathC1IA8_cS1_EERKT_NS1_6formatE
.LEHE262:
	movl	$4, %edx
	movq	%rbx, %rsi
	movq	%r14, %rdi
.LEHB263:
	call	_ZNSt10filesystem9copy_fileERKNS_7__cxx114pathES3_NS_12copy_optionsE@PLT
	movzbl	%al, %esi
	movq	%r12, %rdi
	call	_ZNSo9_M_insertIbEERSoT_@PLT
	movq	%rax, %rdi
	leaq	.LC36(%rip), %rsi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
.LEHE263:
	movq	-792(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-856(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-808(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-824(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r13, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-872(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-816(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movl	$2, %edx
	leaq	.LC50(%rip), %rsi
	movq	%rbx, %rdi
.LEHB264:
	call	_ZNSt10filesystem7__cxx114pathC1IA2_cS1_EERKT_NS1_6formatE
.LEHE264:
	leaq	-720(%rbp), %rdi
	movq	%rbx, %rsi
.LEHB265:
	call	_ZNSt10filesystem5spaceERKNS_7__cxx114pathE@PLT
.LEHE265:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-720(%rbp), %r15
	xorl	%esi, %esi
	movq	-712(%rbp), %r13
	leaq	_ZSt4cout(%rip), %rdi
	cmpq	%r13, %r15
	setnb	%sil
.LEHB266:
	call	_ZNSo9_M_insertIbEERSoT_@PLT
	movq	-704(%rbp), %r12
	xorl	%esi, %esi
	movq	%rax, %rdi
	cmpq	%r12, %r13
	setnb	%sil
	call	_ZNSo9_M_insertIbEERSoT_@PLT
	xorl	%esi, %esi
	testq	%r12, %r12
	movq	%rax, %rdi
	setne	%sil
	call	_ZNSo9_M_insertIbEERSoT_@PLT
	movq	%rbx, %rsi
	leaq	.LC50(%rip), %rdi
	movq	%rax, %r12
	call	statvfs@PLT
	movq	%r12, %rdi
	movl	%eax, %esi
	call	_ZNSolsEi@PLT
	movq	%rax, %rdi
	movq	-160(%rbp), %rax
	xorl	%esi, %esi
	imulq	-168(%rbp), %rax
	cmpq	%r15, %rax
	sete	%sil
	call	_ZNSo9_M_insertIbEERSoT_@PLT
	movq	-96(%rbp), %rsi
	movq	%rax, %rdi
	call	_ZNSo9_M_insertImEERSoT_@PLT
	movq	%rax, %rdi
	leaq	.LC36(%rip), %rsi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
.LEHE266:
	pxor	%xmm0, %xmm0
	movl	$2, %edx
	leaq	.LC50(%rip), %rsi
	movq	%r14, %rdi
	movq	$0, -672(%rbp)
	movaps	%xmm0, -688(%rbp)
.LEHB267:
	call	_ZNSt10filesystem7__cxx114pathC1IA2_cS1_EERKT_NS1_6formatE
.LEHE267:
	leaq	-768(%rbp), %r12
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	movq	%r14, %rsi
	movq	%r12, %rdi
.LEHB268:
	call	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorC1ERKNS0_4pathENS_17directory_optionsEPSt10error_code@PLT
.LEHE268:
	movq	-792(%rbp), %rdi
	leaq	-752(%rbp), %r15
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	leaq	-736(%rbp), %rax
	movq	%rax, -840(%rbp)
	jmp	.L1613
	.p2align 4,,10
	.p2align 3
.L1671:
	cmpb	$0, __libc_single_threaded(%rip)
	je	.L1673
	pxor	%xmm0, %xmm0
	addl	$1, 8(%rax)
	movaps	%xmm0, -736(%rbp)
.L1674:
	movq	-840(%rbp), %rdi
	leaq	-208(%rbp), %rbx
	call	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev@PLT
	movq	%r15, %rdi
	call	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev@PLT
	movq	-792(%rbp), %rdi
	movq	%rbx, -224(%rbp)
	movl	$1952541798, -208(%rbp)
	movq	$4, -216(%rbp)
	movb	$0, -204(%rbp)
.LEHB269:
	call	_ZNSt10filesystem7__cxx114path5_ListC1Ev@PLT
.LEHE269:
	movq	%r14, %rdi
.LEHB270:
	call	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv@PLT
.LEHE270:
	movq	%r12, %rdi
	call	_ZNKSt10filesystem7__cxx1128recursive_directory_iteratordeEv@PLT
	movq	-800(%rbp), %r13
	movq	%rax, %rsi
	movq	%r13, %rdi
.LEHB271:
	call	_ZNKSt10filesystem7__cxx114path8filenameEv
.LEHE271:
	movq	%r14, %rsi
	movq	%r13, %rdi
	call	_ZNKSt10filesystem7__cxx114path7compareERKS1_@PLT
	movq	-240(%rbp), %rsi
	movl	%eax, -832(%rbp)
	testq	%rsi, %rsi
	je	.L1618
	movq	-824(%rbp), %rdi
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE@PLT
.L1618:
	movq	-272(%rbp), %rdi
	leaq	-256(%rbp), %r13
	cmpq	%r13, %rdi
	je	.L1619
	movq	-256(%rbp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1619:
	movq	-192(%rbp), %rsi
	testq	%rsi, %rsi
	je	.L1620
	movq	-792(%rbp), %rdi
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE@PLT
.L1620:
	movq	-224(%rbp), %rdi
	cmpq	%rbx, %rdi
	je	.L1621
	movq	-208(%rbp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1621:
	movl	-832(%rbp), %edx
	testl	%edx, %edx
	je	.L2036
.L1622:
	movzwl	.LC82(%rip), %eax
	movq	-792(%rbp), %rdi
	movq	%rbx, -224(%rbp)
	movq	$1, -216(%rbp)
	movw	%ax, -208(%rbp)
.LEHB272:
	call	_ZNSt10filesystem7__cxx114path5_ListC1Ev@PLT
.LEHE272:
	movq	%r14, %rdi
.LEHB273:
	call	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv@PLT
.LEHE273:
	movq	%r12, %rdi
	call	_ZNKSt10filesystem7__cxx1128recursive_directory_iteratordeEv@PLT
	movq	-800(%rbp), %rdi
	movq	%rax, %rsi
.LEHB274:
	call	_ZNKSt10filesystem7__cxx114path8filenameEv
.LEHE274:
	movq	-800(%rbp), %rdi
	movq	%r14, %rsi
	call	_ZNKSt10filesystem7__cxx114path7compareERKS1_@PLT
	movq	-240(%rbp), %rsi
	movl	%eax, -832(%rbp)
	testq	%rsi, %rsi
	je	.L1626
	movq	-824(%rbp), %rdi
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE@PLT
.L1626:
	movq	-272(%rbp), %rdi
	cmpq	%r13, %rdi
	je	.L1627
	movq	-256(%rbp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1627:
	movq	-192(%rbp), %rsi
	testq	%rsi, %rsi
	je	.L1628
	movq	-792(%rbp), %rdi
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE@PLT
.L1628:
	movq	-224(%rbp), %rdi
	cmpq	%rbx, %rdi
	je	.L1629
	movq	-208(%rbp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L1629:
	movl	-832(%rbp), %eax
	testl	%eax, %eax
	jne	.L1630
	movq	%r12, %rdi
	call	_ZNKSt10filesystem7__cxx1128recursive_directory_iteratordeEv@PLT
	movq	(%rax), %r13
	movq	8(%rax), %rax
	movq	%rbx, -224(%rbp)
	movq	%rax, -832(%rbp)
	testq	%r13, %r13
	jne	.L1631
	testq	%rax, %rax
	jne	.L2037
.L1631:
	cmpq	$15, -832(%rbp)
	ja	.L2038
	cmpq	$1, -832(%rbp)
	jne	.L1639
	movzbl	0(%r13), %eax
	movb	%al, -208(%rbp)
.L1641:
	movq	%rbx, %rax
.L1640:
	movq	-832(%rbp), %rcx
	movq	%rcx, -216(%rbp)
	movb	$0, (%rax,%rcx)
	movq	-680(%rbp), %rax
	movq	-672(%rbp), %rcx
	movq	%rax, -832(%rbp)
	movq	%rcx, -912(%rbp)
	cmpq	%rcx, %rax
	je	.L1642
	leaq	16(%rax), %rdx
	movq	-216(%rbp), %r8
	movq	%rdx, (%rax)
	movq	-224(%rbp), %rax
	cmpq	%rbx, %rax
	je	.L2039
	movq	-832(%rbp), %rcx
	movq	%rax, (%rcx)
	movq	-208(%rbp), %rax
	movq	%rax, 16(%rcx)
.L1644:
	movq	-832(%rbp), %rax
	movq	%r8, 8(%rax)
	addq	$32, %rax
	movq	%rax, -680(%rbp)
.L1645:
	movq	%r12, %rdi
.LEHB275:
	call	_ZNSt10filesystem7__cxx1128recursive_directory_iterator3popEv@PLT
	movdqa	-768(%rbp), %xmm2
	movq	-760(%rbp), %rax
	movaps	%xmm2, -752(%rbp)
	testq	%rax, %rax
	je	.L2035
	cmpb	$0, __libc_single_threaded(%rip)
	je	.L1668
	pxor	%xmm0, %xmm0
	addl	$1, 8(%rax)
	movaps	%xmm0, -736(%rbp)
.L1669:
	movq	-840(%rbp), %rdi
	call	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev@PLT
	movq	%r15, %rdi
	call	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev@PLT
.L1630:
	movq	%r12, %rdi
	call	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorppEv@PLT
.LEHE275:
.L1613:
	movdqa	-768(%rbp), %xmm1
	movq	-760(%rbp), %rax
	movaps	%xmm1, -752(%rbp)
	testq	%rax, %rax
	jne	.L1671
.L2035:
	pxor	%xmm0, %xmm0
	movaps	%xmm0, -736(%rbp)
.L1672:
	movq	-840(%rbp), %rdi
	call	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev@PLT
	movq	%r15, %rdi
	call	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev@PLT
	movq	%r12, %rdi
	call	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev@PLT
	movq	-680(%rbp), %rsi
	subq	-688(%rbp), %rsi
	leaq	_ZSt4cout(%rip), %rdi
	sarq	$5, %rsi
.LEHB276:
	call	_ZNSo9_M_insertImEERSoT_@PLT
	movq	%rax, %rdi
	leaq	.LC36(%rip), %rsi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
	movl	$2, %edx
	leaq	.LC41(%rip), %rsi
	movq	%r14, %rdi
	call	_ZNSt10filesystem7__cxx114pathC1IA10_cS1_EERKT_NS1_6formatE
.LEHE276:
	movq	-800(%rbp), %r15
	movq	%r14, %rsi
	movq	%r15, %rdi
.LEHB277:
	call	_ZNSt10filesystem7__cxx1115directory_entryC1ERKNS0_4pathE
.LEHE277:
	movq	-792(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r15, %rsi
	leaq	_ZSt4cout(%rip), %rdi
.LEHB278:
	call	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
	movzbl	-232(%rbp), %edx
	movq	%rax, %r12
	testb	%dl, %dl
	setne	%bl
	cmpb	$3, %dl
	setne	%al
	andb	%al, %bl
	je	.L2040
.L1676:
	addb	$1, %dl
	setne	%bl
.L1677:
	movzbl	%bl, %esi
	movq	%r12, %rdi
	call	_ZNSo9_M_insertIbEERSoT_@PLT
	movq	%rax, %rbx
	movzbl	-232(%rbp), %eax
	testb	%al, %al
	je	.L1965
	cmpb	$3, %al
	je	.L1965
.L1678:
	xorl	%esi, %esi
	subb	$1, %al
	movq	%rbx, %rdi
	sete	%sil
	call	_ZNSo9_M_insertIbEERSoT_@PLT
	movq	-800(%rbp), %r12
	movq	%rax, %rbx
	movq	%r12, %rdi
	call	_ZNSt10filesystem9file_sizeERKNS_7__cxx114pathE@PLT
	movq	%rax, %rsi
	movq	%rbx, %rdi
	call	_ZNSo9_M_insertImEERSoT_@PLT
	movq	-808(%rbp), %r15
	movl	$2, %edx
	leaq	.LC83(%rip), %rsi
	movq	%rax, %rbx
	movq	%r15, %rdi
	call	_ZNSt10filesystem7__cxx114pathC1IA2_cS1_EERKT_NS1_6formatE
.LEHE278:
	movq	%r15, %rsi
	movq	%r14, %rdi
.LEHB279:
	call	_ZNSt10filesystem7__cxx1115directory_entryC1ERKNS0_4pathE
.LEHE279:
	movq	%r14, %rsi
	movq	%r12, %rdi
	movq	%r12, -800(%rbp)
	call	_ZNKSt10filesystem7__cxx114path7compareERKS1_@PLT
	movq	%rbx, %rdi
	shrl	$31, %eax
	movl	%eax, %esi
.LEHB280:
	call	_ZNSo9_M_insertIbEERSoT_@PLT
	movq	%rax, %rdi
	leaq	.LC36(%rip), %rsi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
.LEHE280:
	movq	-792(%rbp), %r13
	movq	%r13, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-856(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r15, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-816(%rbp), %r12
	movl	$2, %edx
	leaq	.LC73(%rip), %rsi
	movq	%r12, %rdi
.LEHB281:
	call	_ZNSt10filesystem7__cxx114pathC1IA5_cS1_EERKT_NS1_6formatE
.LEHE281:
	movq	%r12, %rdi
.LEHB282:
	call	_ZNSt10filesystem10remove_allERKNS_7__cxx114pathE@PLT
	movq	%rax, %rsi
	leaq	_ZSt4cout(%rip), %rdi
	call	_ZNSo9_M_insertImEERSoT_@PLT
	movq	%rax, %rdi
	leaq	.LC12(%rip), %rsi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
	movl	$2, %edx
	leaq	.LC57(%rip), %rsi
	movq	%r15, %rdi
	movq	%rax, %rbx
	call	_ZNSt10filesystem7__cxx114pathC1IA5_cS1_EERKT_NS1_6formatE
.LEHE282:
	movq	%r15, %rdi
.LEHB283:
	call	_ZNSt10filesystem10remove_allERKNS_7__cxx114pathE@PLT
	movq	%rax, %rsi
	movq	%rbx, %rdi
	call	_ZNSo9_M_insertImEERSoT_@PLT
	movq	%rax, %rdi
	leaq	.LC12(%rip), %rsi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
	movl	$2, %edx
	leaq	.LC73(%rip), %rsi
	movq	%r14, %rdi
	movq	%rax, %rbx
	call	_ZNSt10filesystem7__cxx114pathC1IA5_cS1_EERKT_NS1_6formatE
.LEHE283:
	movq	%r14, %rdi
.LEHB284:
	call	_ZNSt10filesystem6existsERKNS_7__cxx114pathE
	movzbl	%al, %esi
	movq	%rbx, %rdi
	call	_ZNSo9_M_insertIbEERSoT_@PLT
	movq	%rax, %rdi
	leaq	.LC36(%rip), %rsi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
.LEHE284:
	movq	%r13, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-856(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r15, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-872(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r12, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movl	$2, %edx
	leaq	.LC84(%rip), %rsi
	movq	%r14, %rdi
.LEHB285:
	call	_ZNSt10filesystem7__cxx114pathC1IA2_cS1_EERKT_NS1_6formatE
.LEHE285:
	movq	%r14, %rdi
.LEHB286:
	call	_ZNSt10filesystem12current_pathERKNS_7__cxx114pathE@PLT
.LEHE286:
	movq	%r13, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-880(%rbp), %rdi
.LEHB287:
	call	_ZNSt10filesystem10remove_allERKNS_7__cxx114pathE@PLT
	xorl	%esi, %esi
	cmpq	$10, %rax
	leaq	_ZSt4cout(%rip), %rdi
	seta	%sil
	call	_ZNSo9_M_insertIbEERSoT_@PLT
	movq	-880(%rbp), %rdi
	movq	%rax, %rbx
	call	_ZNSt10filesystem6existsERKNS_7__cxx114pathE
	movzbl	%al, %esi
	movq	%rbx, %rdi
	call	_ZNSo9_M_insertIbEERSoT_@PLT
	movq	%rax, %rdi
	leaq	.LC36(%rip), %rsi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
	movq	-864(%rbp), %rbx
	movl	$2, %edx
	leaq	.LC85(%rip), %rsi
	movq	%rbx, %rdi
	call	_ZNSt10filesystem7__cxx114pathC1IA17_cS1_EERKT_NS1_6formatE
.LEHE287:
	movq	%rbx, -864(%rbp)
	movq	%rbx, %rsi
	movq	-848(%rbp), %rbx
	movq	%rbx, %rdi
.LEHB288:
	call	_ZNKSt10filesystem7__cxx114path16lexically_normalEv@PLT
.LEHE288:
	movq	%rbx, %rsi
	leaq	_ZSt4cout(%rip), %rdi
	movq	%rbx, -848(%rbp)
.LEHB289:
	call	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
	movl	$2, %edx
	leaq	.LC86(%rip), %rsi
	movq	%r12, %rdi
	movq	%rax, %rbx
	call	_ZNSt10filesystem7__cxx114pathC1IA5_cS1_EERKT_NS1_6formatE
.LEHE289:
	movl	$2, %edx
	leaq	.LC87(%rip), %rsi
	movq	%r15, %rdi
.LEHB290:
	call	_ZNSt10filesystem7__cxx114pathC1IA7_cS1_EERKT_NS1_6formatE
.LEHE290:
	movq	%r15, %rdx
	movq	%r12, %rsi
	movq	%r14, %rdi
.LEHB291:
	call	_ZNKSt10filesystem7__cxx114path18lexically_relativeERKS1_@PLT
.LEHE291:
	movq	%r14, %rsi
	movq	%rbx, %rdi
.LEHB292:
	call	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
	movq	%rax, %rdi
	leaq	.LC36(%rip), %rsi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
.LEHE292:
	movq	%r13, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-856(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r15, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-872(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r12, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-928(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-848(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-920(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-864(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-824(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-800(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-896(%rbp), %rdi
	call	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED1Ev
	leaq	-624(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-880(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-56(%rbp), %rax
	subq	%fs:40, %rax
	jne	.L2041
	leaq	-40(%rbp), %rsp
	xorl	%eax, %eax
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
	.p2align 4,,10
	.p2align 3
.L1673:
	.cfi_restore_state
	lock addl	$1, 8(%rax)
	pxor	%xmm0, %xmm0
	cmpq	$0, -760(%rbp)
	movaps	%xmm0, -736(%rbp)
	je	.L1672
	jmp	.L1674
	.p2align 4,,10
	.p2align 3
.L2036:
	movq	%r12, %rdi
	call	_ZNSt10filesystem7__cxx1128recursive_directory_iterator25disable_recursion_pendingEv@PLT
	jmp	.L1622
	.p2align 4,,10
	.p2align 3
.L1668:
	lock addl	$1, 8(%rax)
	pxor	%xmm0, %xmm0
	cmpq	$0, -760(%rbp)
	movaps	%xmm0, -736(%rbp)
	jne	.L1669
	jmp	.L1672
	.p2align 4,,10
	.p2align 3
.L1639:
	cmpq	$0, -832(%rbp)
	je	.L1641
	movq	%rbx, %rdi
	jmp	.L1638
	.p2align 4,,10
	.p2align 3
.L2038:
	cmpq	$0, -832(%rbp)
	js	.L2042
	movq	-832(%rbp), %rdi
	addq	$1, %rdi
	js	.L2043
.LEHB293:
	call	_Znwm@PLT
.LEHE293:
	movq	%rax, -224(%rbp)
	movq	%rax, %rdi
	movq	-832(%rbp), %rax
	movq	%rax, -208(%rbp)
.L1638:
	movq	-832(%rbp), %rdx
	movq	%r13, %rsi
	call	memcpy@PLT
	movq	-224(%rbp), %rax
	jmp	.L1640
	.p2align 4,,10
	.p2align 3
.L1642:
	movq	-688(%rbp), %rax
	movq	-832(%rbp), %r13
	movabsq	$288230376151711743, %rdx
	subq	%rax, %r13
	movq	%rax, -904(%rbp)
	movq	%r13, %rax
	sarq	$5, %rax
	cmpq	%rdx, %rax
	je	.L2044
	movq	-904(%rbp), %rsi
	cmpq	%rsi, -832(%rbp)
	je	.L2045
	leaq	(%rax,%rax), %rcx
	movq	%rcx, -888(%rbp)
	cmpq	%rax, %rcx
	jb	.L1808
	xorl	%r8d, %r8d
	testq	%rcx, %rcx
	jne	.L2046
.L1652:
	addq	%r8, %r13
	movq	-224(%rbp), %rax
	movq	-216(%rbp), %r9
	leaq	16(%r13), %rdx
	movq	%rdx, 0(%r13)
	cmpq	%rbx, %rax
	je	.L2047
	movq	%rax, 0(%r13)
	movq	-208(%rbp), %rax
	movq	%rax, 16(%r13)
.L1654:
	movq	-832(%rbp), %rax
	movq	-904(%rbp), %rcx
	movq	%r9, 8(%r13)
	movq	%rbx, -224(%rbp)
	movq	$0, -216(%rbp)
	movb	$0, -208(%rbp)
	cmpq	%rcx, %rax
	je	.L1810
	subq	%rcx, %rax
	leaq	16(%rcx), %rdx
	leaq	(%r8,%rax), %rcx
	movq	%r8, %rax
	movq	%rcx, %r10
	jmp	.L1664
	.p2align 4,,10
	.p2align 3
.L1656:
	movq	%rcx, (%rax)
	movq	(%rdx), %rcx
	movq	%rcx, 16(%rax)
.L1663:
	movq	%rdi, 8(%rax)
	addq	$32, %rax
	addq	$32, %rdx
	cmpq	%r10, %rax
	je	.L2048
.L1664:
	leaq	16(%rax), %rsi
	movq	-8(%rdx), %rdi
	movq	%rsi, (%rax)
	movq	-16(%rdx), %rcx
	cmpq	%rcx, %rdx
	jne	.L1656
	leaq	1(%rdi), %rcx
	cmpl	$8, %ecx
	jnb	.L1657
	testb	$4, %cl
	jne	.L2049
	testl	%ecx, %ecx
	je	.L1663
	movzbl	(%rdx), %edi
	movb	%dil, (%rsi)
	testb	$2, %cl
	jne	.L2026
.L2031:
	movq	-8(%rdx), %rdi
	jmp	.L1663
.L2045:
	movq	%rdx, -888(%rbp)
	addq	$1, %rax
	jc	.L1651
	movabsq	$288230376151711743, %rdx
	cmpq	%rdx, %rax
	cmovbe	%rax, %rdx
	movq	%rdx, -888(%rbp)
.L1651:
	movq	-888(%rbp), %rdi
	salq	$5, %rdi
.LEHB294:
	call	_Znwm@PLT
.LEHE294:
	movq	%rax, %r8
	jmp	.L1652
.L2040:
	movq	%r15, %rdi
.LEHB295:
	call	_ZNSt10filesystem6statusERKNS_7__cxx114pathE@PLT
	movl	%eax, %edx
	testb	%al, %al
	je	.L1677
	jmp	.L1676
.L2048:
	movq	%r10, %rax
.L1655:
	addq	$32, %rax
	movq	%rax, %r13
	movq	-904(%rbp), %rax
	testq	%rax, %rax
	je	.L1665
	movq	-912(%rbp), %rsi
	movq	%rax, %rdi
	movq	%r8, -832(%rbp)
	subq	%rax, %rsi
	call	_ZdlPvm@PLT
	movq	-832(%rbp), %r8
.L1665:
	movq	-888(%rbp), %rax
	movq	-224(%rbp), %rdi
	movq	%r8, -688(%rbp)
	movq	%r13, -680(%rbp)
	salq	$5, %rax
	addq	%rax, %r8
	movq	%r8, -672(%rbp)
	cmpq	%rbx, %rdi
	je	.L1645
	movq	-208(%rbp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
	jmp	.L1645
.L1657:
	movq	(%rdx), %rdi
	movq	%rdi, (%rsi)
	movl	%ecx, %edi
	movq	-8(%rdx,%rdi), %r9
	movq	%r9, -8(%rsi,%rdi)
	leaq	24(%rax), %rdi
	movq	%rdx, %r9
	andq	$-8, %rdi
	subq	%rdi, %rsi
	addl	%esi, %ecx
	subq	%rsi, %r9
	andl	$-8, %ecx
	cmpl	$8, %ecx
	jb	.L2031
	andl	$-8, %ecx
	xorl	%esi, %esi
	movq	%r10, %r13
.L1661:
	movl	%esi, %r10d
	addl	$8, %esi
	movq	(%r9,%r10), %r11
	movq	%r11, (%rdi,%r10)
	cmpl	%ecx, %esi
	jb	.L1661
	movq	%r13, %r10
	jmp	.L2031
.L2039:
	leal	1(%r8), %ecx
	movq	%rdx, %rdi
	movq	%rbx, %rsi
	rep movsb
	jmp	.L1644
.L1965:
	movq	-800(%rbp), %rdi
	call	_ZNSt10filesystem6statusERKNS_7__cxx114pathE@PLT
.LEHE295:
	jmp	.L1678
.L1808:
	movq	%rdx, -888(%rbp)
	jmp	.L1651
.L2047:
	leal	1(%r9), %ecx
	movq	%rdx, %rdi
	movq	%rbx, %rsi
	rep movsb
	jmp	.L1654
.L2043:
	movq	-56(%rbp), %rax
	subq	%fs:40, %rax
	jne	.L2050
.LEHB296:
	call	_ZSt17__throw_bad_allocv@PLT
.L1810:
	movq	%r8, %rax
	jmp	.L1655
.L2049:
	movl	(%rdx), %edi
	movl	%ecx, %ecx
	movl	%edi, (%rsi)
	movl	-4(%rdx,%rcx), %edi
	movl	%edi, -4(%rsi,%rcx)
	movq	-8(%rdx), %rdi
	jmp	.L1663
.L2026:
	movl	%ecx, %ecx
	movzwl	-2(%rdx,%rcx), %edi
	movw	%di, -2(%rsi,%rcx)
	movq	-8(%rdx), %rdi
	jmp	.L1663
.L2046:
	movabsq	$288230376151711743, %rax
	cmpq	%rax, %rcx
	cmovbe	%rcx, %rax
	movq	%rax, -888(%rbp)
	jmp	.L1651
.L2037:
	movq	-56(%rbp), %rax
	subq	%fs:40, %rax
	jne	.L2051
	leaq	.LC0(%rip), %rdi
	call	_ZSt19__throw_logic_errorPKc@PLT
.L2042:
	movq	-56(%rbp), %rax
	subq	%fs:40, %rax
	jne	.L2052
	leaq	.LC5(%rip), %rdi
	call	_ZSt20__throw_length_errorPKc@PLT
.LEHE296:
.L2044:
	movq	-56(%rbp), %rax
	subq	%fs:40, %rax
	jne	.L2053
	leaq	.LC7(%rip), %rdi
.LEHB297:
	call	_ZSt20__throw_length_errorPKc@PLT
.LEHE297:
.L2050:
	call	__stack_chk_fail@PLT
.L2052:
	call	__stack_chk_fail@PLT
.L2041:
	call	__stack_chk_fail@PLT
.L2051:
	call	__stack_chk_fail@PLT
.L2053:
	call	__stack_chk_fail@PLT
.L1955:
	endbr64
	movq	%rax, %rdi
	movq	%rdx, %r12
	jmp	.L1602
.L1845:
	endbr64
	movq	%rax, %rbx
	jmp	.L1719
.L1958:
	endbr64
	movq	%rax, %rdi
	movq	%rdx, %r12
	jmp	.L1609
.L1956:
	endbr64
	movq	%rax, %r13
	movq	%rdx, %r12
	jmp	.L1601
.L1836:
	endbr64
	movq	%rax, %r12
	jmp	.L1706
.L1835:
	endbr64
	movq	%rax, %r14
	jmp	.L1786
.L1834:
	endbr64
	movq	%rax, %r14
	jmp	.L1786
.L1953:
	endbr64
	movq	%rax, %r13
	movq	%rdx, %r12
	jmp	.L1595
.L1870:
	endbr64
	movq	%rax, %rbx
	jmp	.L1741
.L1868:
	endbr64
	movq	%rax, %r14
	jmp	.L1786
.L1869:
	endbr64
	movq	%rax, %r14
	jmp	.L1737
.L1867:
	endbr64
	movq	%rax, %r12
	jmp	.L1735
.L1866:
	endbr64
	movq	%rax, %rbx
	jmp	.L1741
.L1865:
	endbr64
	movq	%rax, %r14
	jmp	.L1786
.L1864:
	endbr64
	movq	%rax, %r14
	jmp	.L1786
.L1949:
	endbr64
	movq	%rax, %rdi
	movq	%rdx, %r12
	jmp	.L1589
.L1947:
	endbr64
	movq	%rax, %r13
	movq	%rdx, %r12
	jmp	.L1581
.L1945:
	endbr64
	movq	%rax, %rdi
	movq	%rdx, %r12
	jmp	.L1583
.L1946:
	endbr64
	movq	%rax, %r13
	movq	%rdx, %r12
	jmp	.L1582
.L1943:
	endbr64
	movq	%rax, %r13
	movq	%rdx, %r12
	jmp	.L1574
.L1844:
	endbr64
	movq	%rax, %rbx
	jmp	.L1720
.L1942:
	endbr64
	movq	%rax, %r13
	movq	%rdx, %r12
	jmp	.L1575
.L1941:
	endbr64
	movq	%rax, %rdi
	movq	%rdx, %r12
	jmp	.L1576
.L1871:
	endbr64
	movq	%rax, %r12
	jmp	.L1740
.L1914:
	endbr64
	movq	%rax, %r14
	jmp	.L1782
.L1913:
	endbr64
	movq	%rax, %rbx
	jmp	.L1783
.L1911:
	endbr64
	movq	%rax, %rbx
	jmp	.L1785
.L1910:
	endbr64
	movq	%rax, %r14
	jmp	.L1786
.L1912:
	endbr64
	movq	%rax, %rbx
	jmp	.L1784
.L1909:
	endbr64
	movq	%rax, %r12
	jmp	.L1778
.L1908:
	endbr64
	movq	%rax, %rbx
	jmp	.L1741
.L1907:
	endbr64
	movq	%rax, %r14
	jmp	.L1786
.L1906:
	endbr64
	movq	%rax, %r14
	jmp	.L1786
.L1905:
	endbr64
	movq	%rax, %r14
	jmp	.L1786
.L1904:
	endbr64
	movq	%rax, %r14
	jmp	.L1786
.L1903:
	endbr64
	movq	%rax, %r14
	jmp	.L1786
.L1902:
	endbr64
	movq	%rax, %r14
	jmp	.L1786
.L1901:
	endbr64
	movq	%rax, %r12
	jmp	.L1766
.L1900:
	endbr64
	movq	%rax, %r12
	jmp	.L1767
.L1899:
	endbr64
	movq	%rax, %r12
	jmp	.L1768
.L1898:
	endbr64
	movq	%rax, %r12
	jmp	.L1769
.L1897:
	endbr64
	movq	%rax, %r14
	jmp	.L1770
.L1896:
	endbr64
	movq	%rax, %r14
	jmp	.L1786
.L1895:
	endbr64
	movq	%rax, %r14
	jmp	.L1786
.L1894:
	endbr64
	movq	%rax, %r14
	jmp	.L1786
.L1893:
	endbr64
	movq	%rax, %r12
	jmp	.L1762
.L1892:
	endbr64
	movq	%rax, %r14
	jmp	.L1786
.L1891:
	endbr64
	movq	%rax, %r14
	jmp	.L1786
.L1890:
	endbr64
	movq	%rax, %r14
	jmp	.L1786
.L1889:
	endbr64
	movq	%rax, %r12
	jmp	.L1758
.L1888:
	endbr64
	movq	%rax, %r14
	jmp	.L1786
.L1887:
	endbr64
	movq	%rax, %r12
	jmp	.L1756
.L1886:
	endbr64
	movq	%rax, %r14
	jmp	.L1786
.L1885:
	endbr64
	movq	%rax, %r12
	jmp	.L1754
.L1884:
	endbr64
	movq	%rax, %r14
	jmp	.L1786
.L1883:
	endbr64
	movq	%rax, %r12
	jmp	.L1752
.L1882:
	endbr64
	movq	%rax, %r14
	jmp	.L1786
.L1881:
	endbr64
	movq	%rax, %r12
	jmp	.L1748
.L1880:
	endbr64
	movq	%rax, %r12
	jmp	.L1749
.L1879:
	endbr64
	movq	%rax, %rbx
	jmp	.L1750
.L1829:
	endbr64
	movq	%rax, %r14
	jmp	.L1786
.L1828:
	endbr64
	movq	%rax, %r12
	jmp	.L1696
.L1827:
	endbr64
	movq	%rax, %r14
	jmp	.L1786
.L1826:
	endbr64
	movq	%rax, %r12
	jmp	.L1694
.L1825:
	endbr64
	movq	%rax, %r14
	jmp	.L1786
.L1824:
	endbr64
	movq	%rax, %r12
	jmp	.L1692
.L1823:
	endbr64
	movq	%rax, %rbx
	jmp	.L2032
.L1822:
	endbr64
	movq	%rax, %r12
	jmp	.L1690
.L1821:
	endbr64
	movq	%rax, %rbx
	jmp	.L2032
.L1820:
	endbr64
	movq	%rax, %r12
	jmp	.L1688
.L1819:
	endbr64
	movq	%rax, %rbx
	jmp	.L2032
.L1818:
	endbr64
	movq	%rax, %r12
	jmp	.L1685
.L1863:
	endbr64
	movq	%rax, %r14
	jmp	.L1786
.L1862:
	endbr64
	movq	%rax, %r14
	jmp	.L1786
.L1860:
	endbr64
	movq	%rax, %rbx
	jmp	.L1722
.L1859:
	endbr64
	movq	%rax, %rbx
	jmp	.L1723
.L1861:
	endbr64
	movq	%rax, %r13
	jmp	.L1721
.L1858:
	endbr64
	movq	%rax, %rbx
	jmp	.L1724
.L1857:
	endbr64
	movq	%rax, %rbx
	jmp	.L1725
.L1856:
	endbr64
	movq	%rax, %rbx
	jmp	.L1726
.L1855:
	endbr64
	movq	%rax, %rbx
	jmp	.L1727
.L1854:
	endbr64
	movq	%rax, %rbx
	jmp	.L1728
.L1853:
	endbr64
	movq	%rax, %rbx
	jmp	.L1729
.L1852:
	endbr64
	movq	%rax, %rbx
	jmp	.L1730
.L1939:
	endbr64
	movq	%rax, %rbx
	jmp	.L1569
.L1938:
	endbr64
	movq	%rax, %rbx
	leaq	-608(%rbp), %rax
	movq	%rax, -840(%rbp)
	jmp	.L2034
.L1918:
	endbr64
	movq	%rax, %rbx
	jmp	.L1789
.L1962:
	endbr64
	movq	%rax, %rbx
	jmp	.L1615
.L1961:
	endbr64
	movq	%rax, %rbx
	jmp	.L1616
.L1930:
	endbr64
	movq	%rax, %rbx
	jmp	.L1799
.L1931:
	endbr64
	movq	%rax, %rbx
	jmp	.L1804
.L1933:
	endbr64
	movq	%rax, %rbx
	jmp	.L1802
.L1932:
	endbr64
	movq	%rax, %rbx
	jmp	.L1803
.L1878:
	endbr64
	movq	%rax, %rbx
	jmp	.L1751
.L1877:
	endbr64
	movq	%rax, %r12
	jmp	.L1742
.L1876:
	endbr64
	movq	%rax, %r12
	jmp	.L1743
.L1875:
	endbr64
	movq	%rax, %rbx
	jmp	.L1744
.L1874:
	endbr64
	movq	%rax, %rbx
	jmp	.L1745
.L1873:
	endbr64
	movq	%rax, %rbx
	jmp	.L1746
.L1872:
	endbr64
	movq	%rax, %rbx
	jmp	.L1747
.L1960:
	endbr64
	movq	%rax, %r13
	movq	%rdx, %r12
	jmp	.L1607
.L1926:
	endbr64
	movq	%rax, %rbx
	jmp	.L1793
.L1927:
	endbr64
	movq	%rax, %rbx
	jmp	.L1798
.L1928:
	endbr64
	movq	%rax, %rbx
	jmp	.L1797
.L1929:
	endbr64
	movq	%rax, %rbx
	jmp	.L1796
.L1921:
	endbr64
	movq	%rax, %rbx
	jmp	.L1791
.L1925:
	endbr64
	movq	%rax, %rbx
	jmp	.L1794
.L1934:
	endbr64
	movq	%rax, %rbx
	jmp	.L1801
.L1935:
	endbr64
	movq	%rax, %rbx
	jmp	.L1800
.L1959:
	endbr64
	movq	%rax, %r13
	movq	%rdx, %r12
	jmp	.L1608
.L1840:
	endbr64
	movq	%rax, %r12
	jmp	.L1711
.L1839:
	endbr64
	movq	%rax, %r14
	jmp	.L1786
.L1838:
	endbr64
	movq	%rax, %r12
	jmp	.L1704
.L1837:
	endbr64
	movq	%rax, %r12
	jmp	.L1705
.L1842:
	endbr64
	movq	%rax, %r12
	jmp	.L1709
.L1841:
	endbr64
	movq	%rax, %r12
	jmp	.L1710
.L1843:
	endbr64
	movq	%rax, %r12
	jmp	.L1708
.L1812:
	endbr64
	movq	%rax, %r12
	jmp	.L1680
.L1811:
	endbr64
	movq	%rax, %r14
	jmp	.L1681
.L1937:
	endbr64
	movq	%rax, %r14
	jmp	.L1565
.L1833:
	endbr64
	movq	%rax, %r14
	jmp	.L1786
.L1832:
	endbr64
	movq	%rax, %r12
	jmp	.L1700
.L1831:
	endbr64
	movq	%rax, %r14
	jmp	.L1786
.L1830:
	endbr64
	movq	%rax, %r12
	jmp	.L1698
.L1917:
	endbr64
	movq	%rax, %rbx
	jmp	.L1792
.L1922:
	endbr64
	movq	%rax, %rbx
	jmp	.L1788
.L1916:
	endbr64
	movq	%rax, %r14
	jmp	.L1786
.L1915:
	endbr64
	movq	%rax, %r12
	jmp	.L1781
.L1924:
	endbr64
	movq	%rax, %rbx
	jmp	.L1795
.L1936:
	endbr64
	movq	%rax, %r15
	leaq	-176(%rbp), %rbx
	jmp	.L1566
.L1952:
	endbr64
	movq	%rax, %rdi
	movq	%rdx, %r12
	jmp	.L1596
.L1950:
	endbr64
	movq	%rax, %r13
	movq	%rdx, %r12
	jmp	.L1588
.L1963:
	endbr64
	movq	%rax, %rbx
	jmp	.L1625
.L1919:
	endbr64
	movq	%rax, %rbx
	jmp	.L1617
.L1920:
	endbr64
	movq	%rax, %rbx
	jmp	.L1790
.L1964:
	endbr64
	movq	%rax, %rbx
	jmp	.L1624
.L1817:
	endbr64
	movq	%rax, %rbx
	jmp	.L1686
.L1816:
	endbr64
	movq	%rax, %rbx
	jmp	.L1687
.L1815:
	endbr64
	movq	%rax, %r12
	jmp	.L1683
.L1814:
	endbr64
	movq	%rax, %rbx
	jmp	.L1741
.L2014:
	endbr64
	jmp	.L2015
.L1848:
	endbr64
	movq	%rax, %rbx
	jmp	.L1716
.L1847:
	endbr64
	movq	%rax, %rbx
	jmp	.L1717
.L1846:
	endbr64
	movq	%rax, %rbx
	jmp	.L1718
.L1923:
	endbr64
	movq	%rax, %rbx
	jmp	.L1792
.L1850:
	endbr64
	movq	%rax, %r14
	jmp	.L1714
.L1849:
	endbr64
	movq	%rax, %rbx
	jmp	.L1715
.L1851:
	endbr64
	movq	%rax, %r13
	jmp	.L1713
	.section	.gcc_except_table
	.align 4
.LLSDA6038:
	.byte	0xff
	.byte	0x9b
	.uleb128 .LLSDATT6038-.LLSDATTD6038
.LLSDATTD6038:
	.byte	0x1
	.uleb128 .LLSDACSE6038-.LLSDACSB6038
.LLSDACSB6038:
	.uleb128 .LEHB93-.LFB6038
	.uleb128 .LEHE93-.LEHB93
	.uleb128 .L1936-.LFB6038
	.uleb128 0
	.uleb128 .LEHB94-.LFB6038
	.uleb128 .LEHE94-.LEHB94
	.uleb128 .L1937-.LFB6038
	.uleb128 0
	.uleb128 .LEHB95-.LFB6038
	.uleb128 .LEHE95-.LEHB95
	.uleb128 .L1811-.LFB6038
	.uleb128 0
	.uleb128 .LEHB96-.LFB6038
	.uleb128 .LEHE96-.LEHB96
	.uleb128 .L1812-.LFB6038
	.uleb128 0
	.uleb128 .LEHB97-.LFB6038
	.uleb128 .LEHE97-.LEHB97
	.uleb128 .L2014-.LFB6038
	.uleb128 0
	.uleb128 .LEHB98-.LFB6038
	.uleb128 .LEHE98-.LEHB98
	.uleb128 .L1814-.LFB6038
	.uleb128 0
	.uleb128 .LEHB99-.LFB6038
	.uleb128 .LEHE99-.LEHB99
	.uleb128 .L1815-.LFB6038
	.uleb128 0
	.uleb128 .LEHB100-.LFB6038
	.uleb128 .LEHE100-.LEHB100
	.uleb128 .L2014-.LFB6038
	.uleb128 0
	.uleb128 .LEHB101-.LFB6038
	.uleb128 .LEHE101-.LEHB101
	.uleb128 .L1816-.LFB6038
	.uleb128 0
	.uleb128 .LEHB102-.LFB6038
	.uleb128 .LEHE102-.LEHB102
	.uleb128 .L1817-.LFB6038
	.uleb128 0
	.uleb128 .LEHB103-.LFB6038
	.uleb128 .LEHE103-.LEHB103
	.uleb128 .L1818-.LFB6038
	.uleb128 0
	.uleb128 .LEHB104-.LFB6038
	.uleb128 .LEHE104-.LEHB104
	.uleb128 .L2014-.LFB6038
	.uleb128 0
	.uleb128 .LEHB105-.LFB6038
	.uleb128 .LEHE105-.LEHB105
	.uleb128 .L1819-.LFB6038
	.uleb128 0
	.uleb128 .LEHB106-.LFB6038
	.uleb128 .LEHE106-.LEHB106
	.uleb128 .L1820-.LFB6038
	.uleb128 0
	.uleb128 .LEHB107-.LFB6038
	.uleb128 .LEHE107-.LEHB107
	.uleb128 .L2014-.LFB6038
	.uleb128 0
	.uleb128 .LEHB108-.LFB6038
	.uleb128 .LEHE108-.LEHB108
	.uleb128 .L1821-.LFB6038
	.uleb128 0
	.uleb128 .LEHB109-.LFB6038
	.uleb128 .LEHE109-.LEHB109
	.uleb128 .L1822-.LFB6038
	.uleb128 0
	.uleb128 .LEHB110-.LFB6038
	.uleb128 .LEHE110-.LEHB110
	.uleb128 .L2014-.LFB6038
	.uleb128 0
	.uleb128 .LEHB111-.LFB6038
	.uleb128 .LEHE111-.LEHB111
	.uleb128 .L1823-.LFB6038
	.uleb128 0
	.uleb128 .LEHB112-.LFB6038
	.uleb128 .LEHE112-.LEHB112
	.uleb128 .L1824-.LFB6038
	.uleb128 0
	.uleb128 .LEHB113-.LFB6038
	.uleb128 .LEHE113-.LEHB113
	.uleb128 .L2014-.LFB6038
	.uleb128 0
	.uleb128 .LEHB114-.LFB6038
	.uleb128 .LEHE114-.LEHB114
	.uleb128 .L1825-.LFB6038
	.uleb128 0
	.uleb128 .LEHB115-.LFB6038
	.uleb128 .LEHE115-.LEHB115
	.uleb128 .L1826-.LFB6038
	.uleb128 0
	.uleb128 .LEHB116-.LFB6038
	.uleb128 .LEHE116-.LEHB116
	.uleb128 .L2014-.LFB6038
	.uleb128 0
	.uleb128 .LEHB117-.LFB6038
	.uleb128 .LEHE117-.LEHB117
	.uleb128 .L1827-.LFB6038
	.uleb128 0
	.uleb128 .LEHB118-.LFB6038
	.uleb128 .LEHE118-.LEHB118
	.uleb128 .L1828-.LFB6038
	.uleb128 0
	.uleb128 .LEHB119-.LFB6038
	.uleb128 .LEHE119-.LEHB119
	.uleb128 .L2014-.LFB6038
	.uleb128 0
	.uleb128 .LEHB120-.LFB6038
	.uleb128 .LEHE120-.LEHB120
	.uleb128 .L1829-.LFB6038
	.uleb128 0
	.uleb128 .LEHB121-.LFB6038
	.uleb128 .LEHE121-.LEHB121
	.uleb128 .L1830-.LFB6038
	.uleb128 0
	.uleb128 .LEHB122-.LFB6038
	.uleb128 .LEHE122-.LEHB122
	.uleb128 .L2014-.LFB6038
	.uleb128 0
	.uleb128 .LEHB123-.LFB6038
	.uleb128 .LEHE123-.LEHB123
	.uleb128 .L1831-.LFB6038
	.uleb128 0
	.uleb128 .LEHB124-.LFB6038
	.uleb128 .LEHE124-.LEHB124
	.uleb128 .L1832-.LFB6038
	.uleb128 0
	.uleb128 .LEHB125-.LFB6038
	.uleb128 .LEHE125-.LEHB125
	.uleb128 .L2014-.LFB6038
	.uleb128 0
	.uleb128 .LEHB126-.LFB6038
	.uleb128 .LEHE126-.LEHB126
	.uleb128 .L1833-.LFB6038
	.uleb128 0
	.uleb128 .LEHB127-.LFB6038
	.uleb128 .LEHE127-.LEHB127
	.uleb128 .L2014-.LFB6038
	.uleb128 0
	.uleb128 .LEHB128-.LFB6038
	.uleb128 .LEHE128-.LEHB128
	.uleb128 .L1834-.LFB6038
	.uleb128 0
	.uleb128 .LEHB129-.LFB6038
	.uleb128 .LEHE129-.LEHB129
	.uleb128 .L2014-.LFB6038
	.uleb128 0
	.uleb128 .LEHB130-.LFB6038
	.uleb128 .LEHE130-.LEHB130
	.uleb128 .L1835-.LFB6038
	.uleb128 0
	.uleb128 .LEHB131-.LFB6038
	.uleb128 .LEHE131-.LEHB131
	.uleb128 .L1836-.LFB6038
	.uleb128 0
	.uleb128 .LEHB132-.LFB6038
	.uleb128 .LEHE132-.LEHB132
	.uleb128 .L1837-.LFB6038
	.uleb128 0
	.uleb128 .LEHB133-.LFB6038
	.uleb128 .LEHE133-.LEHB133
	.uleb128 .L1838-.LFB6038
	.uleb128 0
	.uleb128 .LEHB134-.LFB6038
	.uleb128 .LEHE134-.LEHB134
	.uleb128 .L2014-.LFB6038
	.uleb128 0
	.uleb128 .LEHB135-.LFB6038
	.uleb128 .LEHE135-.LEHB135
	.uleb128 .L1839-.LFB6038
	.uleb128 0
	.uleb128 .LEHB136-.LFB6038
	.uleb128 .LEHE136-.LEHB136
	.uleb128 .L1840-.LFB6038
	.uleb128 0
	.uleb128 .LEHB137-.LFB6038
	.uleb128 .LEHE137-.LEHB137
	.uleb128 .L1841-.LFB6038
	.uleb128 0
	.uleb128 .LEHB138-.LFB6038
	.uleb128 .LEHE138-.LEHB138
	.uleb128 .L1842-.LFB6038
	.uleb128 0
	.uleb128 .LEHB139-.LFB6038
	.uleb128 .LEHE139-.LEHB139
	.uleb128 .L1843-.LFB6038
	.uleb128 0
	.uleb128 .LEHB140-.LFB6038
	.uleb128 .LEHE140-.LEHB140
	.uleb128 .L2014-.LFB6038
	.uleb128 0
	.uleb128 .LEHB141-.LFB6038
	.uleb128 .LEHE141-.LEHB141
	.uleb128 .L1844-.LFB6038
	.uleb128 0
	.uleb128 .LEHB142-.LFB6038
	.uleb128 .LEHE142-.LEHB142
	.uleb128 .L1845-.LFB6038
	.uleb128 0
	.uleb128 .LEHB143-.LFB6038
	.uleb128 .LEHE143-.LEHB143
	.uleb128 .L1846-.LFB6038
	.uleb128 0
	.uleb128 .LEHB144-.LFB6038
	.uleb128 .LEHE144-.LEHB144
	.uleb128 .L1847-.LFB6038
	.uleb128 0
	.uleb128 .LEHB145-.LFB6038
	.uleb128 .LEHE145-.LEHB145
	.uleb128 .L1848-.LFB6038
	.uleb128 0
	.uleb128 .LEHB146-.LFB6038
	.uleb128 .LEHE146-.LEHB146
	.uleb128 .L1849-.LFB6038
	.uleb128 0
	.uleb128 .LEHB147-.LFB6038
	.uleb128 .LEHE147-.LEHB147
	.uleb128 .L1850-.LFB6038
	.uleb128 0
	.uleb128 .LEHB148-.LFB6038
	.uleb128 .LEHE148-.LEHB148
	.uleb128 .L1851-.LFB6038
	.uleb128 0
	.uleb128 .LEHB149-.LFB6038
	.uleb128 .LEHE149-.LEHB149
	.uleb128 .L1938-.LFB6038
	.uleb128 0
	.uleb128 .LEHB150-.LFB6038
	.uleb128 .LEHE150-.LEHB150
	.uleb128 .L1939-.LFB6038
	.uleb128 0
	.uleb128 .LEHB151-.LFB6038
	.uleb128 .LEHE151-.LEHB151
	.uleb128 .L1852-.LFB6038
	.uleb128 0
	.uleb128 .LEHB152-.LFB6038
	.uleb128 .LEHE152-.LEHB152
	.uleb128 .L1853-.LFB6038
	.uleb128 0
	.uleb128 .LEHB153-.LFB6038
	.uleb128 .LEHE153-.LEHB153
	.uleb128 .L1854-.LFB6038
	.uleb128 0
	.uleb128 .LEHB154-.LFB6038
	.uleb128 .LEHE154-.LEHB154
	.uleb128 .L1855-.LFB6038
	.uleb128 0
	.uleb128 .LEHB155-.LFB6038
	.uleb128 .LEHE155-.LEHB155
	.uleb128 .L1856-.LFB6038
	.uleb128 0
	.uleb128 .LEHB156-.LFB6038
	.uleb128 .LEHE156-.LEHB156
	.uleb128 .L1857-.LFB6038
	.uleb128 0
	.uleb128 .LEHB157-.LFB6038
	.uleb128 .LEHE157-.LEHB157
	.uleb128 .L1858-.LFB6038
	.uleb128 0
	.uleb128 .LEHB158-.LFB6038
	.uleb128 .LEHE158-.LEHB158
	.uleb128 .L1859-.LFB6038
	.uleb128 0
	.uleb128 .LEHB159-.LFB6038
	.uleb128 .LEHE159-.LEHB159
	.uleb128 .L1860-.LFB6038
	.uleb128 0
	.uleb128 .LEHB160-.LFB6038
	.uleb128 .LEHE160-.LEHB160
	.uleb128 .L1861-.LFB6038
	.uleb128 0
	.uleb128 .LEHB161-.LFB6038
	.uleb128 .LEHE161-.LEHB161
	.uleb128 .L2014-.LFB6038
	.uleb128 0
	.uleb128 .LEHB162-.LFB6038
	.uleb128 .LEHE162-.LEHB162
	.uleb128 .L1862-.LFB6038
	.uleb128 0
	.uleb128 .LEHB163-.LFB6038
	.uleb128 .LEHE163-.LEHB163
	.uleb128 .L2014-.LFB6038
	.uleb128 0
	.uleb128 .LEHB164-.LFB6038
	.uleb128 .LEHE164-.LEHB164
	.uleb128 .L1863-.LFB6038
	.uleb128 0
	.uleb128 .LEHB165-.LFB6038
	.uleb128 .LEHE165-.LEHB165
	.uleb128 .L2014-.LFB6038
	.uleb128 0
	.uleb128 .LEHB166-.LFB6038
	.uleb128 .LEHE166-.LEHB166
	.uleb128 .L1864-.LFB6038
	.uleb128 0
	.uleb128 .LEHB167-.LFB6038
	.uleb128 .LEHE167-.LEHB167
	.uleb128 .L2014-.LFB6038
	.uleb128 0
	.uleb128 .LEHB168-.LFB6038
	.uleb128 .LEHE168-.LEHB168
	.uleb128 .L1865-.LFB6038
	.uleb128 0
	.uleb128 .LEHB169-.LFB6038
	.uleb128 .LEHE169-.LEHB169
	.uleb128 .L2014-.LFB6038
	.uleb128 0
	.uleb128 .LEHB170-.LFB6038
	.uleb128 .LEHE170-.LEHB170
	.uleb128 .L1866-.LFB6038
	.uleb128 0
	.uleb128 .LEHB171-.LFB6038
	.uleb128 .LEHE171-.LEHB171
	.uleb128 .L1867-.LFB6038
	.uleb128 0
	.uleb128 .LEHB172-.LFB6038
	.uleb128 .LEHE172-.LEHB172
	.uleb128 .L2014-.LFB6038
	.uleb128 0
	.uleb128 .LEHB173-.LFB6038
	.uleb128 .LEHE173-.LEHB173
	.uleb128 .L1868-.LFB6038
	.uleb128 0
	.uleb128 .LEHB174-.LFB6038
	.uleb128 .LEHE174-.LEHB174
	.uleb128 .L1869-.LFB6038
	.uleb128 0
	.uleb128 .LEHB175-.LFB6038
	.uleb128 .LEHE175-.LEHB175
	.uleb128 .L2014-.LFB6038
	.uleb128 0
	.uleb128 .LEHB176-.LFB6038
	.uleb128 .LEHE176-.LEHB176
	.uleb128 .L1870-.LFB6038
	.uleb128 0
	.uleb128 .LEHB177-.LFB6038
	.uleb128 .LEHE177-.LEHB177
	.uleb128 .L1871-.LFB6038
	.uleb128 0
	.uleb128 .LEHB178-.LFB6038
	.uleb128 .LEHE178-.LEHB178
	.uleb128 .L1941-.LFB6038
	.uleb128 0x3
	.uleb128 .LEHB179-.LFB6038
	.uleb128 .LEHE179-.LEHB179
	.uleb128 .L1942-.LFB6038
	.uleb128 0x3
	.uleb128 .LEHB180-.LFB6038
	.uleb128 .LEHE180-.LEHB180
	.uleb128 .L1943-.LFB6038
	.uleb128 0x3
	.uleb128 .LEHB181-.LFB6038
	.uleb128 .LEHE181-.LEHB181
	.uleb128 .L1941-.LFB6038
	.uleb128 0x3
	.uleb128 .LEHB182-.LFB6038
	.uleb128 .LEHE182-.LEHB182
	.uleb128 .L1945-.LFB6038
	.uleb128 0x3
	.uleb128 .LEHB183-.LFB6038
	.uleb128 .LEHE183-.LEHB183
	.uleb128 .L1946-.LFB6038
	.uleb128 0x3
	.uleb128 .LEHB184-.LFB6038
	.uleb128 .LEHE184-.LEHB184
	.uleb128 .L1947-.LFB6038
	.uleb128 0x3
	.uleb128 .LEHB185-.LFB6038
	.uleb128 .LEHE185-.LEHB185
	.uleb128 .L1945-.LFB6038
	.uleb128 0x3
	.uleb128 .LEHB186-.LFB6038
	.uleb128 .LEHE186-.LEHB186
	.uleb128 .L1949-.LFB6038
	.uleb128 0x3
	.uleb128 .LEHB187-.LFB6038
	.uleb128 .LEHE187-.LEHB187
	.uleb128 .L1950-.LFB6038
	.uleb128 0x3
	.uleb128 .LEHB188-.LFB6038
	.uleb128 .LEHE188-.LEHB188
	.uleb128 .L1949-.LFB6038
	.uleb128 0x3
	.uleb128 .LEHB189-.LFB6038
	.uleb128 .LEHE189-.LEHB189
	.uleb128 .L1952-.LFB6038
	.uleb128 0x3
	.uleb128 .LEHB190-.LFB6038
	.uleb128 .LEHE190-.LEHB190
	.uleb128 .L1953-.LFB6038
	.uleb128 0x3
	.uleb128 .LEHB191-.LFB6038
	.uleb128 .LEHE191-.LEHB191
	.uleb128 .L1952-.LFB6038
	.uleb128 0x3
	.uleb128 .LEHB192-.LFB6038
	.uleb128 .LEHE192-.LEHB192
	.uleb128 .L1955-.LFB6038
	.uleb128 0x3
	.uleb128 .LEHB193-.LFB6038
	.uleb128 .LEHE193-.LEHB193
	.uleb128 .L1956-.LFB6038
	.uleb128 0x3
	.uleb128 .LEHB194-.LFB6038
	.uleb128 .LEHE194-.LEHB194
	.uleb128 .L1955-.LFB6038
	.uleb128 0x3
	.uleb128 .LEHB195-.LFB6038
	.uleb128 .LEHE195-.LEHB195
	.uleb128 .L1958-.LFB6038
	.uleb128 0x3
	.uleb128 .LEHB196-.LFB6038
	.uleb128 .LEHE196-.LEHB196
	.uleb128 .L1959-.LFB6038
	.uleb128 0x3
	.uleb128 .LEHB197-.LFB6038
	.uleb128 .LEHE197-.LEHB197
	.uleb128 .L1960-.LFB6038
	.uleb128 0x3
	.uleb128 .LEHB198-.LFB6038
	.uleb128 .LEHE198-.LEHB198
	.uleb128 .L1958-.LFB6038
	.uleb128 0x3
	.uleb128 .LEHB199-.LFB6038
	.uleb128 .LEHE199-.LEHB199
	.uleb128 .L2014-.LFB6038
	.uleb128 0
	.uleb128 .LEHB200-.LFB6038
	.uleb128 .LEHE200-.LEHB200
	.uleb128 .L1872-.LFB6038
	.uleb128 0
	.uleb128 .LEHB201-.LFB6038
	.uleb128 .LEHE201-.LEHB201
	.uleb128 .L1873-.LFB6038
	.uleb128 0
	.uleb128 .LEHB202-.LFB6038
	.uleb128 .LEHE202-.LEHB202
	.uleb128 .L1874-.LFB6038
	.uleb128 0
	.uleb128 .LEHB203-.LFB6038
	.uleb128 .LEHE203-.LEHB203
	.uleb128 .L1875-.LFB6038
	.uleb128 0
	.uleb128 .LEHB204-.LFB6038
	.uleb128 .LEHE204-.LEHB204
	.uleb128 .L1876-.LFB6038
	.uleb128 0
	.uleb128 .LEHB205-.LFB6038
	.uleb128 .LEHE205-.LEHB205
	.uleb128 .L1877-.LFB6038
	.uleb128 0
	.uleb128 .LEHB206-.LFB6038
	.uleb128 .LEHE206-.LEHB206
	.uleb128 .L2014-.LFB6038
	.uleb128 0
	.uleb128 .LEHB207-.LFB6038
	.uleb128 .LEHE207-.LEHB207
	.uleb128 .L1878-.LFB6038
	.uleb128 0
	.uleb128 .LEHB208-.LFB6038
	.uleb128 .LEHE208-.LEHB208
	.uleb128 .L1879-.LFB6038
	.uleb128 0
	.uleb128 .LEHB209-.LFB6038
	.uleb128 .LEHE209-.LEHB209
	.uleb128 .L1880-.LFB6038
	.uleb128 0
	.uleb128 .LEHB210-.LFB6038
	.uleb128 .LEHE210-.LEHB210
	.uleb128 .L1881-.LFB6038
	.uleb128 0
	.uleb128 .LEHB211-.LFB6038
	.uleb128 .LEHE211-.LEHB211
	.uleb128 .L2014-.LFB6038
	.uleb128 0
	.uleb128 .LEHB212-.LFB6038
	.uleb128 .LEHE212-.LEHB212
	.uleb128 .L1882-.LFB6038
	.uleb128 0
	.uleb128 .LEHB213-.LFB6038
	.uleb128 .LEHE213-.LEHB213
	.uleb128 .L1883-.LFB6038
	.uleb128 0
	.uleb128 .LEHB214-.LFB6038
	.uleb128 .LEHE214-.LEHB214
	.uleb128 .L2014-.LFB6038
	.uleb128 0
	.uleb128 .LEHB215-.LFB6038
	.uleb128 .LEHE215-.LEHB215
	.uleb128 .L1884-.LFB6038
	.uleb128 0
	.uleb128 .LEHB216-.LFB6038
	.uleb128 .LEHE216-.LEHB216
	.uleb128 .L1885-.LFB6038
	.uleb128 0
	.uleb128 .LEHB217-.LFB6038
	.uleb128 .LEHE217-.LEHB217
	.uleb128 .L2014-.LFB6038
	.uleb128 0
	.uleb128 .LEHB218-.LFB6038
	.uleb128 .LEHE218-.LEHB218
	.uleb128 .L1886-.LFB6038
	.uleb128 0
	.uleb128 .LEHB219-.LFB6038
	.uleb128 .LEHE219-.LEHB219
	.uleb128 .L1887-.LFB6038
	.uleb128 0
	.uleb128 .LEHB220-.LFB6038
	.uleb128 .LEHE220-.LEHB220
	.uleb128 .L2014-.LFB6038
	.uleb128 0
	.uleb128 .LEHB221-.LFB6038
	.uleb128 .LEHE221-.LEHB221
	.uleb128 .L1888-.LFB6038
	.uleb128 0
	.uleb128 .LEHB222-.LFB6038
	.uleb128 .LEHE222-.LEHB222
	.uleb128 .L1889-.LFB6038
	.uleb128 0
	.uleb128 .LEHB223-.LFB6038
	.uleb128 .LEHE223-.LEHB223
	.uleb128 .L2014-.LFB6038
	.uleb128 0
	.uleb128 .LEHB224-.LFB6038
	.uleb128 .LEHE224-.LEHB224
	.uleb128 .L1890-.LFB6038
	.uleb128 0
	.uleb128 .LEHB225-.LFB6038
	.uleb128 .LEHE225-.LEHB225
	.uleb128 .L2014-.LFB6038
	.uleb128 0
	.uleb128 .LEHB226-.LFB6038
	.uleb128 .LEHE226-.LEHB226
	.uleb128 .L1891-.LFB6038
	.uleb128 0
	.uleb128 .LEHB227-.LFB6038
	.uleb128 .LEHE227-.LEHB227
	.uleb128 .L2014-.LFB6038
	.uleb128 0
	.uleb128 .LEHB228-.LFB6038
	.uleb128 .LEHE228-.LEHB228
	.uleb128 .L1892-.LFB6038
	.uleb128 0
	.uleb128 .LEHB229-.LFB6038
	.uleb128 .LEHE229-.LEHB229
	.uleb128 .L1893-.LFB6038
	.uleb128 0
	.uleb128 .LEHB230-.LFB6038
	.uleb128 .LEHE230-.LEHB230
	.uleb128 .L2014-.LFB6038
	.uleb128 0
	.uleb128 .LEHB231-.LFB6038
	.uleb128 .LEHE231-.LEHB231
	.uleb128 .L1894-.LFB6038
	.uleb128 0
	.uleb128 .LEHB232-.LFB6038
	.uleb128 .LEHE232-.LEHB232
	.uleb128 .L2014-.LFB6038
	.uleb128 0
	.uleb128 .LEHB233-.LFB6038
	.uleb128 .LEHE233-.LEHB233
	.uleb128 .L1895-.LFB6038
	.uleb128 0
	.uleb128 .LEHB234-.LFB6038
	.uleb128 .LEHE234-.LEHB234
	.uleb128 .L2014-.LFB6038
	.uleb128 0
	.uleb128 .LEHB235-.LFB6038
	.uleb128 .LEHE235-.LEHB235
	.uleb128 .L1896-.LFB6038
	.uleb128 0
	.uleb128 .LEHB236-.LFB6038
	.uleb128 .LEHE236-.LEHB236
	.uleb128 .L1897-.LFB6038
	.uleb128 0
	.uleb128 .LEHB237-.LFB6038
	.uleb128 .LEHE237-.LEHB237
	.uleb128 .L1898-.LFB6038
	.uleb128 0
	.uleb128 .LEHB238-.LFB6038
	.uleb128 .LEHE238-.LEHB238
	.uleb128 .L1899-.LFB6038
	.uleb128 0
	.uleb128 .LEHB239-.LFB6038
	.uleb128 .LEHE239-.LEHB239
	.uleb128 .L1900-.LFB6038
	.uleb128 0
	.uleb128 .LEHB240-.LFB6038
	.uleb128 .LEHE240-.LEHB240
	.uleb128 .L1901-.LFB6038
	.uleb128 0
	.uleb128 .LEHB241-.LFB6038
	.uleb128 .LEHE241-.LEHB241
	.uleb128 .L2014-.LFB6038
	.uleb128 0
	.uleb128 .LEHB242-.LFB6038
	.uleb128 .LEHE242-.LEHB242
	.uleb128 .L1902-.LFB6038
	.uleb128 0
	.uleb128 .LEHB243-.LFB6038
	.uleb128 .LEHE243-.LEHB243
	.uleb128 .L2014-.LFB6038
	.uleb128 0
	.uleb128 .LEHB244-.LFB6038
	.uleb128 .LEHE244-.LEHB244
	.uleb128 .L1903-.LFB6038
	.uleb128 0
	.uleb128 .LEHB245-.LFB6038
	.uleb128 .LEHE245-.LEHB245
	.uleb128 .L2014-.LFB6038
	.uleb128 0
	.uleb128 .LEHB246-.LFB6038
	.uleb128 .LEHE246-.LEHB246
	.uleb128 .L1904-.LFB6038
	.uleb128 0
	.uleb128 .LEHB247-.LFB6038
	.uleb128 .LEHE247-.LEHB247
	.uleb128 .L2014-.LFB6038
	.uleb128 0
	.uleb128 .LEHB248-.LFB6038
	.uleb128 .LEHE248-.LEHB248
	.uleb128 .L1905-.LFB6038
	.uleb128 0
	.uleb128 .LEHB249-.LFB6038
	.uleb128 .LEHE249-.LEHB249
	.uleb128 .L2014-.LFB6038
	.uleb128 0
	.uleb128 .LEHB250-.LFB6038
	.uleb128 .LEHE250-.LEHB250
	.uleb128 .L1906-.LFB6038
	.uleb128 0
	.uleb128 .LEHB251-.LFB6038
	.uleb128 .LEHE251-.LEHB251
	.uleb128 .L2014-.LFB6038
	.uleb128 0
	.uleb128 .LEHB252-.LFB6038
	.uleb128 .LEHE252-.LEHB252
	.uleb128 .L1907-.LFB6038
	.uleb128 0
	.uleb128 .LEHB253-.LFB6038
	.uleb128 .LEHE253-.LEHB253
	.uleb128 .L2014-.LFB6038
	.uleb128 0
	.uleb128 .LEHB254-.LFB6038
	.uleb128 .LEHE254-.LEHB254
	.uleb128 .L1908-.LFB6038
	.uleb128 0
	.uleb128 .LEHB255-.LFB6038
	.uleb128 .LEHE255-.LEHB255
	.uleb128 .L1909-.LFB6038
	.uleb128 0
	.uleb128 .LEHB256-.LFB6038
	.uleb128 .LEHE256-.LEHB256
	.uleb128 .L2014-.LFB6038
	.uleb128 0
	.uleb128 .LEHB257-.LFB6038
	.uleb128 .LEHE257-.LEHB257
	.uleb128 .L1910-.LFB6038
	.uleb128 0
	.uleb128 .LEHB258-.LFB6038
	.uleb128 .LEHE258-.LEHB258
	.uleb128 .L2014-.LFB6038
	.uleb128 0
	.uleb128 .LEHB259-.LFB6038
	.uleb128 .LEHE259-.LEHB259
	.uleb128 .L1911-.LFB6038
	.uleb128 0
	.uleb128 .LEHB260-.LFB6038
	.uleb128 .LEHE260-.LEHB260
	.uleb128 .L1912-.LFB6038
	.uleb128 0
	.uleb128 .LEHB261-.LFB6038
	.uleb128 .LEHE261-.LEHB261
	.uleb128 .L1913-.LFB6038
	.uleb128 0
	.uleb128 .LEHB262-.LFB6038
	.uleb128 .LEHE262-.LEHB262
	.uleb128 .L1914-.LFB6038
	.uleb128 0
	.uleb128 .LEHB263-.LFB6038
	.uleb128 .LEHE263-.LEHB263
	.uleb128 .L1915-.LFB6038
	.uleb128 0
	.uleb128 .LEHB264-.LFB6038
	.uleb128 .LEHE264-.LEHB264
	.uleb128 .L2014-.LFB6038
	.uleb128 0
	.uleb128 .LEHB265-.LFB6038
	.uleb128 .LEHE265-.LEHB265
	.uleb128 .L1916-.LFB6038
	.uleb128 0
	.uleb128 .LEHB266-.LFB6038
	.uleb128 .LEHE266-.LEHB266
	.uleb128 .L2014-.LFB6038
	.uleb128 0
	.uleb128 .LEHB267-.LFB6038
	.uleb128 .LEHE267-.LEHB267
	.uleb128 .L1922-.LFB6038
	.uleb128 0
	.uleb128 .LEHB268-.LFB6038
	.uleb128 .LEHE268-.LEHB268
	.uleb128 .L1917-.LFB6038
	.uleb128 0
	.uleb128 .LEHB269-.LFB6038
	.uleb128 .LEHE269-.LEHB269
	.uleb128 .L1961-.LFB6038
	.uleb128 0
	.uleb128 .LEHB270-.LFB6038
	.uleb128 .LEHE270-.LEHB270
	.uleb128 .L1962-.LFB6038
	.uleb128 0
	.uleb128 .LEHB271-.LFB6038
	.uleb128 .LEHE271-.LEHB271
	.uleb128 .L1918-.LFB6038
	.uleb128 0
	.uleb128 .LEHB272-.LFB6038
	.uleb128 .LEHE272-.LEHB272
	.uleb128 .L1963-.LFB6038
	.uleb128 0
	.uleb128 .LEHB273-.LFB6038
	.uleb128 .LEHE273-.LEHB273
	.uleb128 .L1964-.LFB6038
	.uleb128 0
	.uleb128 .LEHB274-.LFB6038
	.uleb128 .LEHE274-.LEHB274
	.uleb128 .L1920-.LFB6038
	.uleb128 0
	.uleb128 .LEHB275-.LFB6038
	.uleb128 .LEHE275-.LEHB275
	.uleb128 .L1919-.LFB6038
	.uleb128 0
	.uleb128 .LEHB276-.LFB6038
	.uleb128 .LEHE276-.LEHB276
	.uleb128 .L1922-.LFB6038
	.uleb128 0
	.uleb128 .LEHB277-.LFB6038
	.uleb128 .LEHE277-.LEHB277
	.uleb128 .L1923-.LFB6038
	.uleb128 0
	.uleb128 .LEHB278-.LFB6038
	.uleb128 .LEHE278-.LEHB278
	.uleb128 .L1924-.LFB6038
	.uleb128 0
	.uleb128 .LEHB279-.LFB6038
	.uleb128 .LEHE279-.LEHB279
	.uleb128 .L1925-.LFB6038
	.uleb128 0
	.uleb128 .LEHB280-.LFB6038
	.uleb128 .LEHE280-.LEHB280
	.uleb128 .L1926-.LFB6038
	.uleb128 0
	.uleb128 .LEHB281-.LFB6038
	.uleb128 .LEHE281-.LEHB281
	.uleb128 .L1924-.LFB6038
	.uleb128 0
	.uleb128 .LEHB282-.LFB6038
	.uleb128 .LEHE282-.LEHB282
	.uleb128 .L1927-.LFB6038
	.uleb128 0
	.uleb128 .LEHB283-.LFB6038
	.uleb128 .LEHE283-.LEHB283
	.uleb128 .L1928-.LFB6038
	.uleb128 0
	.uleb128 .LEHB284-.LFB6038
	.uleb128 .LEHE284-.LEHB284
	.uleb128 .L1929-.LFB6038
	.uleb128 0
	.uleb128 .LEHB285-.LFB6038
	.uleb128 .LEHE285-.LEHB285
	.uleb128 .L1924-.LFB6038
	.uleb128 0
	.uleb128 .LEHB286-.LFB6038
	.uleb128 .LEHE286-.LEHB286
	.uleb128 .L1930-.LFB6038
	.uleb128 0
	.uleb128 .LEHB287-.LFB6038
	.uleb128 .LEHE287-.LEHB287
	.uleb128 .L1924-.LFB6038
	.uleb128 0
	.uleb128 .LEHB288-.LFB6038
	.uleb128 .LEHE288-.LEHB288
	.uleb128 .L1931-.LFB6038
	.uleb128 0
	.uleb128 .LEHB289-.LFB6038
	.uleb128 .LEHE289-.LEHB289
	.uleb128 .L1932-.LFB6038
	.uleb128 0
	.uleb128 .LEHB290-.LFB6038
	.uleb128 .LEHE290-.LEHB290
	.uleb128 .L1933-.LFB6038
	.uleb128 0
	.uleb128 .LEHB291-.LFB6038
	.uleb128 .LEHE291-.LEHB291
	.uleb128 .L1934-.LFB6038
	.uleb128 0
	.uleb128 .LEHB292-.LFB6038
	.uleb128 .LEHE292-.LEHB292
	.uleb128 .L1935-.LFB6038
	.uleb128 0
	.uleb128 .LEHB293-.LFB6038
	.uleb128 .LEHE293-.LEHB293
	.uleb128 .L1919-.LFB6038
	.uleb128 0
	.uleb128 .LEHB294-.LFB6038
	.uleb128 .LEHE294-.LEHB294
	.uleb128 .L1921-.LFB6038
	.uleb128 0
	.uleb128 .LEHB295-.LFB6038
	.uleb128 .LEHE295-.LEHB295
	.uleb128 .L1924-.LFB6038
	.uleb128 0
	.uleb128 .LEHB296-.LFB6038
	.uleb128 .LEHE296-.LEHB296
	.uleb128 .L1919-.LFB6038
	.uleb128 0
	.uleb128 .LEHB297-.LFB6038
	.uleb128 .LEHE297-.LEHB297
	.uleb128 .L1921-.LFB6038
	.uleb128 0
.LLSDACSE6038:
	.byte	0
	.byte	0
	.byte	0x1
	.byte	0x7d
	.align 4
	.long	DW.ref._ZTINSt10filesystem7__cxx1116filesystem_errorE-.
.LLSDATT6038:
	.section	.text.startup
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDAC6038
	.type	main.cold, @function
main.cold:
.LFSB6038:
.L1601:
	.cfi_def_cfa 6, 16
	.cfi_offset 3, -56
	.cfi_offset 6, -16
	.cfi_offset 12, -48
	.cfi_offset 13, -40
	.cfi_offset 14, -32
	.cfi_offset 15, -24
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r13, %rdi
.L1602:
	subq	$1, %r12
	jne	.L2033
	call	__cxa_begin_catch@PLT
	movl	16(%rax), %r9d
	movq	%rax, %r13
	movq	%rax, %rdi
	movl	%r9d, -840(%rbp)
	call	_ZNKSt10filesystem7__cxx1116filesystem_error5path2Ev@PLT
	movq	%r13, %rdi
	movq	%r13, -832(%rbp)
	movq	(%rax), %r12
	call	_ZNKSt10filesystem7__cxx1116filesystem_error5path1Ev@PLT
	movq	-832(%rbp), %rdi
	movq	(%rax), %r13
	movq	(%rdi), %rax
	call	*16(%rax)
	movl	-840(%rbp), %r9d
	movq	%r12, %r8
	movq	%r13, %rcx
	movq	%rax, %rdx
	leaq	.LC69(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
.LEHB298:
	call	__printf_chk@PLT
.LEHE298:
.LEHB299:
	call	__cxa_end_catch@PLT
.LEHE299:
	jmp	.L1600
.L1713:
	movq	-792(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	movq	%r13, %r14
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1714:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	movq	%r14, %rbx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1715:
	movq	-856(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-808(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1716:
	movq	-824(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-800(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1717:
	leaq	-384(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-848(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1718:
	movq	-872(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-816(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1719:
	leaq	-432(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-864(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1720:
	leaq	-480(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r12, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1571:
	leaq	-624(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-880(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-56(%rbp), %rax
	subq	%fs:40, %rax
	jne	.L2054
	movq	%rbx, %rdi
.LEHB300:
	call	_Unwind_Resume@PLT
.LEHE300:
.L1607:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1608:
	movq	-792(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r13, %rdi
.L1609:
	subq	$1, %r12
	je	.L1611
.L2033:
	movq	%rdi, %rbx
	jmp	.L1571
.L1611:
	call	__cxa_begin_catch@PLT
	movl	16(%rax), %r9d
	movq	%rax, %r13
	movq	%rax, %rdi
	movl	%r9d, -840(%rbp)
	call	_ZNKSt10filesystem7__cxx1116filesystem_error5path2Ev@PLT
	movq	%r13, %rdi
	movq	%r13, -832(%rbp)
	movq	(%rax), %r12
	call	_ZNKSt10filesystem7__cxx1116filesystem_error5path1Ev@PLT
	movq	-832(%rbp), %rdi
	movq	(%rax), %r13
	movq	(%rdi), %rax
	call	*16(%rax)
	movl	-840(%rbp), %r9d
	movq	%r12, %r8
	movq	%r13, %rcx
	movq	%rax, %rdx
	leaq	.LC69(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
.LEHB301:
	call	__printf_chk@PLT
.LEHE301:
.LEHB302:
	call	__cxa_end_catch@PLT
.LEHE302:
	jmp	.L1606
.L2054:
	call	__stack_chk_fail@PLT
.L1813:
	endbr64
.L2015:
	movq	%rax, %rbx
	jmp	.L1571
.L1954:
	endbr64
	movq	%rax, %rbx
	call	__cxa_end_catch@PLT
	jmp	.L1571
.L1957:
	endbr64
	movq	%rax, %rbx
	call	__cxa_end_catch@PLT
	jmp	.L1571
.L1704:
	leaq	-288(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-808(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1705:
	movq	-824(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-800(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1706:
	movq	-792(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	movq	%r12, %r14
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1786:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	movq	%r14, %rbx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1571
.L1595:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r13, %rdi
.L1596:
	subq	$1, %r12
	jne	.L2033
	call	__cxa_begin_catch@PLT
	movl	16(%rax), %r9d
	movq	%rax, %r13
	movq	%rax, %rdi
	movl	%r9d, -840(%rbp)
	call	_ZNKSt10filesystem7__cxx1116filesystem_error5path2Ev@PLT
	movq	%r13, %rdi
	movq	%r13, -832(%rbp)
	movq	(%rax), %r12
	call	_ZNKSt10filesystem7__cxx1116filesystem_error5path1Ev@PLT
	movq	-832(%rbp), %rdi
	movq	(%rax), %r13
	movq	(%rdi), %rax
	call	*16(%rax)
	movl	-840(%rbp), %r9d
	movq	%r12, %r8
	movq	%r13, %rcx
	movq	%rax, %rdx
	leaq	.LC69(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
.LEHB303:
	call	__printf_chk@PLT
.LEHE303:
.LEHB304:
	call	__cxa_end_catch@PLT
.LEHE304:
	jmp	.L1594
.L1737:
	movq	-680(%rbp), %rdi
	testq	%rdi, %rdi
	je	.L1786
	call	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_releaseEv
	jmp	.L1786
.L1740:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	movq	%r12, %rbx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1741:
	movq	-792(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
.L2032:
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1571
.L1951:
	endbr64
	movq	%rax, %rbx
	call	__cxa_end_catch@PLT
	jmp	.L1571
.L1735:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	movq	%r12, %rbx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1741
.L1588:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r13, %rdi
.L1589:
	subq	$1, %r12
	jne	.L2033
	call	__cxa_begin_catch@PLT
	movl	16(%rax), %r9d
	movq	%rax, %r13
	movq	%rax, %rdi
	movl	%r9d, -840(%rbp)
	call	_ZNKSt10filesystem7__cxx1116filesystem_error5path2Ev@PLT
	movq	%r13, %rdi
	movq	%r13, -832(%rbp)
	movq	(%rax), %r12
	call	_ZNKSt10filesystem7__cxx1116filesystem_error5path1Ev@PLT
	movq	-832(%rbp), %rdi
	movq	(%rax), %r13
	movq	(%rdi), %rax
	call	*16(%rax)
	movl	-840(%rbp), %r9d
	movq	%r12, %r8
	movq	%r13, %rcx
	movq	%rax, %rdx
	leaq	.LC69(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
.LEHB305:
	call	__printf_chk@PLT
.LEHE305:
.LEHB306:
	call	__cxa_end_catch@PLT
.LEHE306:
	jmp	.L1587
.L1581:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1582:
	movq	-792(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r13, %rdi
.L1583:
	subq	$1, %r12
	jne	.L2033
	call	__cxa_begin_catch@PLT
	movl	16(%rax), %r9d
	movq	%rax, %r13
	movq	%rax, %rdi
	movl	%r9d, -840(%rbp)
	call	_ZNKSt10filesystem7__cxx1116filesystem_error5path2Ev@PLT
	movq	%r13, %rdi
	movq	%r13, -832(%rbp)
	movq	(%rax), %r12
	call	_ZNKSt10filesystem7__cxx1116filesystem_error5path1Ev@PLT
	movq	-832(%rbp), %rdi
	movq	(%rax), %r13
	movq	(%rdi), %rax
	call	*16(%rax)
	movl	-840(%rbp), %r9d
	movq	%r12, %r8
	movq	%r13, %rcx
	movq	%rax, %rdx
	leaq	.LC69(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
.LEHB307:
	call	__printf_chk@PLT
.LEHE307:
.LEHB308:
	call	__cxa_end_catch@PLT
.LEHE308:
	jmp	.L1580
.L1574:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1575:
	movq	-792(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r13, %rdi
.L1576:
	subq	$1, %r12
	jne	.L2033
	call	__cxa_begin_catch@PLT
	movl	16(%rax), %r9d
	movq	%rax, %r13
	movq	%rax, %rdi
	movl	%r9d, -840(%rbp)
	call	_ZNKSt10filesystem7__cxx1116filesystem_error5path2Ev@PLT
	movq	%r13, %rdi
	movq	%r13, -832(%rbp)
	movq	(%rax), %r12
	call	_ZNKSt10filesystem7__cxx1116filesystem_error5path1Ev@PLT
	movq	-832(%rbp), %rdi
	movq	(%rax), %r13
	movq	(%rdi), %rax
	call	*16(%rax)
	movl	-840(%rbp), %r9d
	movq	%r12, %r8
	movq	%r13, %rcx
	movq	%rax, %rdx
	leaq	.LC69(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
.LEHB309:
	call	__printf_chk@PLT
.LEHE309:
.LEHB310:
	call	__cxa_end_catch@PLT
.LEHE310:
	jmp	.L1573
.L1948:
	endbr64
	movq	%rax, %rbx
	call	__cxa_end_catch@PLT
	jmp	.L1571
.L1944:
	endbr64
	movq	%rax, %rbx
	call	__cxa_end_catch@PLT
	jmp	.L1571
.L1781:
	movq	-792(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	movq	%r12, %r14
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1782:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	movq	%r14, %rbx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1783:
	movq	-856(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-808(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1784:
	movq	-824(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-800(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1785:
	movq	-872(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-816(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1571
.L1778:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	movq	%r12, %rbx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1741
.L1766:
	movq	-848(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1767:
	movq	-824(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-800(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1768:
	movq	-816(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1769:
	movq	-792(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	movq	%r12, %r14
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1770:
	movq	-808(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1786
.L1762:
	movq	-792(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	movq	%r12, %r14
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1786
.L1758:
	movq	-792(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	movq	%r12, %r14
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1786
.L1756:
	movq	-792(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	movq	%r12, %r14
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1786
.L1754:
	movq	-792(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	movq	%r12, %r14
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1786
.L1752:
	movq	-792(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	movq	%r12, %r14
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1786
.L1748:
	movq	-808(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1749:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	movq	%r12, %rbx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1750:
	movq	-824(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-800(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1751:
	movq	-792(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1571
.L1696:
	movq	-792(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	movq	%r12, %r14
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1786
.L1694:
	movq	-792(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	movq	%r12, %r14
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1786
.L1692:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	movq	%r12, %rbx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L2032
.L1690:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	movq	%r12, %rbx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L2032
.L1688:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	movq	%r12, %rbx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L2032
.L1685:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	movq	%r12, %rbx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1686:
	movq	-792(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1687:
	leaq	-240(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-800(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1571
.L1721:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	movq	%r13, %rbx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1722:
	movq	-824(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-800(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1723:
	movq	-792(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1724:
	movq	-856(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-808(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1725:
	movq	-928(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-848(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1726:
	movq	-872(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-816(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1727:
	movq	-920(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-864(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1728:
	movq	-904(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r12, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1729:
	leaq	-528(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-912(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1730:
	movq	-888(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
.L2034:
	movq	-840(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1571
.L1789:
	movq	-792(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1617:
	movq	%r12, %rdi
	call	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev@PLT
.L1788:
	movq	-896(%rbp), %rdi
	call	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED1Ev
	jmp	.L1571
.L1615:
	movq	-792(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
.L1616:
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1617
.L1799:
	movq	-792(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1795:
	movq	-824(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-800(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1788
.L1800:
	movq	-792(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1801:
	movq	-856(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-808(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1802:
	movq	-872(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-816(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1803:
	movq	-928(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-848(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1804:
	movq	-920(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-864(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1795
.L1742:
	movq	-848(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1743:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	movq	%r12, %rbx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1744:
	movq	-824(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-800(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1745:
	movq	-792(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1746:
	movq	-872(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-816(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1747:
	movq	-856(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-808(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1571
.L1793:
	movq	-792(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1794:
	movq	-856(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-808(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1795
.L1796:
	movq	-792(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1797:
	movq	-856(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-808(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1798:
	movq	-872(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-816(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1795
.L1791:
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1617
.L1708:
	leaq	-336(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-816(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1709:
	movq	-856(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-808(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1710:
	movq	-824(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	-800(%rbp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1711:
	movq	-792(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	movq	%r12, %r14
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1786
.L1940:
	endbr64
	movq	%rax, %rbx
	call	__cxa_end_catch@PLT
	jmp	.L1571
.L1680:
	leaq	-192(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	movq	%r12, %r14
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1681:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-56(%rbp), %rax
	subq	%fs:40, %rax
	jne	.L2055
	movq	%r14, %rdi
.LEHB311:
	call	_Unwind_Resume@PLT
.L1565:
	movq	%r15, %rdi
	movq	%r14, %r15
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
.L1566:
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	-56(%rbp), %rax
	subq	%fs:40, %rax
	jne	.L2056
	movq	%r15, %rdi
	call	_Unwind_Resume@PLT
.LEHE311:
.L2055:
	call	__stack_chk_fail@PLT
.L1700:
	movq	-792(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	movq	%r12, %r14
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1786
.L1698:
	movq	-792(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	movq	%r12, %r14
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1786
.L1792:
	movq	-792(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1788
.L2056:
	call	__stack_chk_fail@PLT
.L1624:
	movq	-792(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
.L1625:
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1617
.L1790:
	movq	-792(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%r14, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1617
.L1683:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	movq	%rbx, %rdi
	movq	%r12, %rbx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1741
.L1569:
	movq	-888(%rbp), %rdi
	call	_ZNSt10unique_ptrINSt10filesystem7__cxx114path5_List5_ImplENS3_13_Impl_deleterEED1Ev
	jmp	.L2034
	.cfi_endproc
.LFE6038:
	.section	.gcc_except_table
	.align 4
.LLSDAC6038:
	.byte	0xff
	.byte	0x9b
	.uleb128 .LLSDATTC6038-.LLSDATTDC6038
.LLSDATTDC6038:
	.byte	0x1
	.uleb128 .LLSDACSEC6038-.LLSDACSBC6038
.LLSDACSBC6038:
	.uleb128 .LEHB298-.LCOLDB89
	.uleb128 .LEHE298-.LEHB298
	.uleb128 .L1954-.LCOLDB89
	.uleb128 0
	.uleb128 .LEHB299-.LCOLDB89
	.uleb128 .LEHE299-.LEHB299
	.uleb128 .L1813-.LCOLDB89
	.uleb128 0
	.uleb128 .LEHB300-.LCOLDB89
	.uleb128 .LEHE300-.LEHB300
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB301-.LCOLDB89
	.uleb128 .LEHE301-.LEHB301
	.uleb128 .L1957-.LCOLDB89
	.uleb128 0
	.uleb128 .LEHB302-.LCOLDB89
	.uleb128 .LEHE302-.LEHB302
	.uleb128 .L1813-.LCOLDB89
	.uleb128 0
	.uleb128 .LEHB303-.LCOLDB89
	.uleb128 .LEHE303-.LEHB303
	.uleb128 .L1951-.LCOLDB89
	.uleb128 0
	.uleb128 .LEHB304-.LCOLDB89
	.uleb128 .LEHE304-.LEHB304
	.uleb128 .L1813-.LCOLDB89
	.uleb128 0
	.uleb128 .LEHB305-.LCOLDB89
	.uleb128 .LEHE305-.LEHB305
	.uleb128 .L1948-.LCOLDB89
	.uleb128 0
	.uleb128 .LEHB306-.LCOLDB89
	.uleb128 .LEHE306-.LEHB306
	.uleb128 .L1813-.LCOLDB89
	.uleb128 0
	.uleb128 .LEHB307-.LCOLDB89
	.uleb128 .LEHE307-.LEHB307
	.uleb128 .L1944-.LCOLDB89
	.uleb128 0
	.uleb128 .LEHB308-.LCOLDB89
	.uleb128 .LEHE308-.LEHB308
	.uleb128 .L1813-.LCOLDB89
	.uleb128 0
	.uleb128 .LEHB309-.LCOLDB89
	.uleb128 .LEHE309-.LEHB309
	.uleb128 .L1940-.LCOLDB89
	.uleb128 0
	.uleb128 .LEHB310-.LCOLDB89
	.uleb128 .LEHE310-.LEHB310
	.uleb128 .L1813-.LCOLDB89
	.uleb128 0
	.uleb128 .LEHB311-.LCOLDB89
	.uleb128 .LEHE311-.LEHB311
	.uleb128 0
	.uleb128 0
.LLSDACSEC6038:
	.byte	0
	.byte	0
	.byte	0x1
	.byte	0x7d
	.align 4
	.long	DW.ref._ZTINSt10filesystem7__cxx1116filesystem_errorE-.
.LLSDATTC6038:
	.section	.text.unlikely
	.section	.text.startup
	.size	main, .-main
	.section	.text.unlikely
	.size	main.cold, .-main.cold
.LCOLDE89:
	.section	.text.startup
.LHOTE89:
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC16:
	.quad	3688503277381496880
	.quad	3976738051646829616
	.align 16
.LC17:
	.quad	3544667369688283184
	.quad	3832902143785906737
	.align 16
.LC18:
	.quad	4121136918051239473
	.quad	3689066235924983858
	.align 16
.LC19:
	.quad	3977301010190316594
	.quad	3545230328231770162
	.align 16
.LC20:
	.quad	3833465102329393715
	.quad	4121699876594726451
	.align 16
.LC21:
	.quad	3689629194468470836
	.quad	3977863968733803572
	.align 16
.LC22:
	.quad	3545793286775257140
	.quad	3834028060872880693
	.align 16
.LC23:
	.quad	4122262835138213429
	.quad	3690192153011957814
	.align 16
.LC24:
	.quad	3978426927277290550
	.quad	3546356245318744118
	.align 16
.LC25:
	.quad	3834591019416367671
	.quad	4122825793681700407
	.align 16
.LC26:
	.quad	3690755111555444792
	.quad	3978989885820777528
	.align 16
.LC27:
	.quad	3546919203862231096
	.quad	3835153977959854649
	.align 16
.LC28:
	.quad	4122263930388298034
	.quad	16106987313379638
	.section	.data.rel.ro,"aw"
	.align 8
.LC32:
	.quad	_ZTVNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEEE+24
	.align 8
.LC33:
	.quad	_ZTVSt15basic_streambufIcSt11char_traitsIcEE+16
	.align 8
.LC34:
	.quad	_ZTVNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEEE+16
	.section	.rodata.cst2,"aM",@progbits,2
	.align 2
.LC82:
	.byte	100
	.byte	0
	.hidden	DW.ref._ZTINSt10filesystem7__cxx1116filesystem_errorE
	.weak	DW.ref._ZTINSt10filesystem7__cxx1116filesystem_errorE
	.section	.data.rel.local.DW.ref._ZTINSt10filesystem7__cxx1116filesystem_errorE,"awG",@progbits,DW.ref._ZTINSt10filesystem7__cxx1116filesystem_errorE,comdat
	.align 8
	.type	DW.ref._ZTINSt10filesystem7__cxx1116filesystem_errorE, @object
	.size	DW.ref._ZTINSt10filesystem7__cxx1116filesystem_errorE, 8
DW.ref._ZTINSt10filesystem7__cxx1116filesystem_errorE:
	.quad	_ZTINSt10filesystem7__cxx1116filesystem_errorE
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
