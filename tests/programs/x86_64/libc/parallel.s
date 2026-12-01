	.file	"parallel.cpp"
	.text
	.section	.text._ZNSt6thread24_M_thread_deps_never_runEv,"axG",@progbits,_ZNSt6thread24_M_thread_deps_never_runEv,comdat
	.p2align 4
	.weak	_ZNSt6thread24_M_thread_deps_never_runEv
	.type	_ZNSt6thread24_M_thread_deps_never_runEv, @function
_ZNSt6thread24_M_thread_deps_never_runEv:
.LFB3768:
	.cfi_startproc
	endbr64
	ret
	.cfi_endproc
.LFE3768:
	.size	_ZNSt6thread24_M_thread_deps_never_runEv, .-_ZNSt6thread24_M_thread_deps_never_runEv
	.section	.text._ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEE6_M_runEv,"axG",@progbits,_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEE6_M_runEv,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEE6_M_runEv
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEE6_M_runEv, @function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEE6_M_runEv:
.LFB5592:
	.cfi_startproc
	endbr64
	movl	8(%rdi), %edx
	movq	16(%rdi), %rax
	movl	%edx, %edi
	jmp	*%rax
	.cfi_endproc
.LFE5592:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEE6_M_runEv, .-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEE6_M_runEv
	.text
	.p2align 4
	.type	_ZL4worki, @function
_ZL4worki:
.LFB4360:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pxor	%xmm4, %xmm4
	leaq	_ZL5sieve(%rip), %rcx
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
	movslq	%edi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	imull	$1000, %ebp, %edx
	movq	%rbp, %rax
	leal	1(%rbp), %r15d
	cvtsi2sdl	%ebp, %xmm4
	salq	$13, %rax
	addq	%rcx, %rax
	subq	$56, %rsp
	.cfi_def_cfa_offset 112
	leal	2(%rdx), %ebx
	leaq	2(%rax), %r13
	movl	%ebx, 24(%rsp)
	leal	8192(%rdx), %r12d
	leaq	8192(%rax), %r14
	movl	$4, 28(%rsp)
	movq	%rax, 32(%rsp)
	movsd	%xmm4, 16(%rsp)
.L14:
	movq	32(%rsp), %rdi
	movl	$1024, %ecx
	movl	24(%rsp), %esi
	movq	%r13, %r8
	movabsq	$72340172838076673, %rax
	rep stosq
	movq	%r13, %rdi
	.p2align 4,,10
	.p2align 3
.L9:
	cmpl	$1, %esi
	setg	%al
	cmpl	$3, %esi
	jle	.L6
	testb	$1, %sil
	je	.L16
	movl	$2, %ecx
	jmp	.L7
	.p2align 4,,10
	.p2align 3
.L8:
	movl	%esi, %eax
	cltd
	idivl	%ecx
	testl	%edx, %edx
	je	.L16
.L7:
	addl	$1, %ecx
	movl	%ecx, %eax
	imull	%ecx, %eax
	cmpl	%esi, %eax
	jle	.L8
	movl	$1, %eax
.L6:
	addl	$1, %esi
	movb	%al, (%r8)
	addq	$1, %r8
	cmpl	%r12d, %esi
	jne	.L9
	movq	$0x000000000, 8(%rsp)
	movl	$1, %ebx
	movq	%rdi, 40(%rsp)
	.p2align 4,,10
	.p2align 3
.L10:
	pxor	%xmm0, %xmm0
	imull	$1664525, %r15d, %r15d
	cvtsi2sdl	%ebx, %xmm0
	mulsd	.LC1(%rip), %xmm0
	addl	$1, %ebx
	mulsd	16(%rsp), %xmm0
	addl	$1013904223, %r15d
	call	sin@PLT
	movl	%r15d, %edx
	movapd	%xmm0, %xmm1
	shrl	$20, %edx
	pxor	%xmm0, %xmm0
	cvtsi2sdl	%edx, %xmm0
	addsd	%xmm1, %xmm0
	addsd	8(%rsp), %xmm0
	movsd	%xmm0, 8(%rsp)
	cmpl	$20000, %ebx
	jne	.L10
	movq	40(%rsp), %rdi
	xorl	%eax, %eax
	movl	%r15d, %fs:state@tpoff
	.p2align 4,,10
	.p2align 3
.L11:
	movzbl	(%rdi), %edx
	addq	$1, %rdi
	addl	%edx, %eax
	cmpq	%rdi, %r14
	jne	.L11
	lock addl	%eax, _ZL6primes(%rip)
	leaq	_ZL4lock(%rip), %rdi
	call	pthread_mutex_lock@PLT
	movl	%eax, %edi
	testl	%eax, %eax
	jne	.L21
	leaq	_ZL4sums(%rip), %rax
	movsd	8(%rsp), %xmm0
	leaq	_ZL4lock(%rip), %rdi
	addsd	(%rax,%rbp,8), %xmm0
	movsd	%xmm0, (%rax,%rbp,8)
	call	pthread_mutex_unlock@PLT
	subl	$1, 28(%rsp)
	je	.L4
	movl	%fs:state@tpoff, %r15d
	jmp	.L14
	.p2align 4,,10
	.p2align 3
.L16:
	xorl	%eax, %eax
	jmp	.L6
.L4:
	addq	$56, %rsp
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
.L21:
	.cfi_restore_state
	call	_ZSt20__throw_system_errori@PLT
	.cfi_endproc
.LFE4360:
	.size	_ZL4worki, .-_ZL4worki
	.section	.text._ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED2Ev,"axG",@progbits,_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED2Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED2Ev, @function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED2Ev:
.LFB5585:
	.cfi_startproc
	endbr64
	leaq	16+_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE(%rip), %rax
	movq	%rax, (%rdi)
	jmp	_ZNSt6thread6_StateD2Ev@PLT
	.cfi_endproc
.LFE5585:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED2Ev, .-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED2Ev
	.weak	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED1Ev
	.set	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED1Ev,_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED2Ev
	.section	.text._ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED0Ev,"axG",@progbits,_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED0Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED0Ev, @function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED0Ev:
.LFB5587:
	.cfi_startproc
	endbr64
	leaq	16+_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE(%rip), %rax
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movq	%rdi, %rbx
	movq	%rax, (%rdi)
	call	_ZNSt6thread6_StateD2Ev@PLT
	movq	%rbx, %rdi
	movl	$24, %esi
	popq	%rbx
	.cfi_def_cfa_offset 8
	jmp	_ZdlPvm@PLT
	.cfi_endproc
.LFE5587:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED0Ev, .-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED0Ev
	.text
	.align 2
	.p2align 4
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEED2Ev, @function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEED2Ev:
.LFB5589:
	.cfi_startproc
	endbr64
	leaq	16+_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEEE(%rip), %rax
	movq	%rax, (%rdi)
	jmp	_ZNSt6thread6_StateD2Ev@PLT
	.cfi_endproc
.LFE5589:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEED2Ev, .-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEED2Ev
	.set	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEED1Ev,_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEED2Ev
	.align 2
	.p2align 4
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEED0Ev, @function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEED0Ev:
.LFB5591:
	.cfi_startproc
	endbr64
	leaq	16+_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEEE(%rip), %rax
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movq	%rdi, %rbx
	movq	%rax, (%rdi)
	call	_ZNSt6thread6_StateD2Ev@PLT
	movq	%rbx, %rdi
	movl	$16, %esi
	popq	%rbx
	.cfi_def_cfa_offset 8
	jmp	_ZdlPvm@PLT
	.cfi_endproc
.LFE5591:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEED0Ev, .-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEED0Ev
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC2:
	.string	"basic_string::_M_create"
.LC3:
	.string	"ab"
	.text
	.align 2
	.p2align 4
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEE6_M_runEv, @function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEE6_M_runEv:
.LFB5593:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	xorl	%r15d, %r15d
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	movl	$97, %r14d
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
	movq	%rdi, 8(%rsp)
	jmp	.L41
	.p2align 4,,10
	.p2align 3
.L30:
	movb	%r14b, (%r12,%rbp)
	movq	(%rbx), %rax
	addl	$1, %r15d
	movq	%r8, 8(%rbx)
	movb	$0, 1(%rax,%rbp)
	cmpl	$2000, %r15d
	je	.L28
	movl	%r15d, %eax
	leaq	.LC3(%rip), %rcx
	andl	$1, %eax
	movzbl	(%rcx,%rax), %r14d
.L41:
	movq	8(%rsp), %rax
	movq	8(%rax), %rbx
	movq	8(%rbx), %rbp
	movq	(%rbx), %r12
	leaq	16(%rbx), %r9
	leaq	1(%rbp), %r8
	cmpq	%r9, %r12
	je	.L47
	movq	16(%rbx), %r13
	cmpq	%r8, %r13
	jnb	.L30
	testq	%r8, %r8
	js	.L48
	addq	%r13, %r13
	cmpq	%r13, %r8
	jb	.L49
	movq	%rbp, %rdi
	addq	$2, %rdi
	js	.L34
	movq	%r8, %r13
.L35:
	movq	%r9, 24(%rsp)
	movq	%r8, 16(%rsp)
	call	_Znwm@PLT
	testq	%rbp, %rbp
	movq	16(%rsp), %r8
	movq	24(%rsp), %r9
	movq	%rax, %r12
	jne	.L31
.L36:
	movq	(%rbx), %rdi
	cmpq	%rdi, %r9
	je	.L39
	movq	16(%rbx), %rax
	movq	%r8, 16(%rsp)
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
	movq	16(%rsp), %r8
.L39:
	movq	%r12, (%rbx)
	movq	%r13, 16(%rbx)
	jmp	.L30
	.p2align 4,,10
	.p2align 3
.L47:
	cmpq	$16, %r8
	jne	.L30
	movl	$31, %edi
	movq	%r9, 24(%rsp)
	movl	$30, %r13d
	movq	%r8, 16(%rsp)
	call	_Znwm@PLT
	movq	16(%rsp), %r8
	movq	24(%rsp), %r9
	movq	%rax, %r12
.L31:
	movq	(%rbx), %rsi
	cmpq	$1, %rbp
	je	.L50
	movq	%rbp, %rdx
	movq	%r12, %rdi
	movq	%r9, 24(%rsp)
	movq	%r8, 16(%rsp)
	call	memcpy@PLT
	movq	24(%rsp), %r9
	movq	16(%rsp), %r8
	jmp	.L36
	.p2align 4,,10
	.p2align 3
.L50:
	movzbl	(%rsi), %eax
	movb	%al, (%r12)
	jmp	.L36
	.p2align 4,,10
	.p2align 3
.L49:
	testq	%r13, %r13
	jns	.L51
.L34:
	call	_ZSt17__throw_bad_allocv@PLT
.L28:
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
.L51:
	.cfi_restore_state
	leaq	1(%r13), %rdi
	jmp	.L35
	.p2align 4,,10
	.p2align 3
.L48:
	leaq	.LC2(%rip), %rdi
	call	_ZSt20__throw_length_errorPKc@PLT
	.cfi_endproc
.LFE5593:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEE6_M_runEv, .-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEE6_M_runEv
	.section	.text._ZNSt6vectorISt6threadSaIS0_EED2Ev,"axG",@progbits,_ZNSt6vectorISt6threadSaIS0_EED5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt6vectorISt6threadSaIS0_EED2Ev
	.type	_ZNSt6vectorISt6threadSaIS0_EED2Ev, @function
_ZNSt6vectorISt6threadSaIS0_EED2Ev:
.LFB4922:
	.cfi_startproc
	endbr64
	movq	8(%rdi), %rdx
	movq	(%rdi), %rcx
	cmpq	%rcx, %rdx
	je	.L53
	movq	%rcx, %rax
	.p2align 4,,10
	.p2align 3
.L55:
	cmpq	$0, (%rax)
	jne	.L61
	addq	$8, %rax
	cmpq	%rax, %rdx
	jne	.L55
.L53:
	testq	%rcx, %rcx
	je	.L52
	movq	16(%rdi), %rsi
	movq	%rcx, %rdi
	subq	%rcx, %rsi
	jmp	_ZdlPvm@PLT
	.p2align 4,,10
	.p2align 3
.L52:
	ret
.L61:
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	call	_ZSt9terminatev@PLT
	.cfi_endproc
.LFE4922:
	.size	_ZNSt6vectorISt6threadSaIS0_EED2Ev, .-_ZNSt6vectorISt6threadSaIS0_EED2Ev
	.weak	_ZNSt6vectorISt6threadSaIS0_EED1Ev
	.set	_ZNSt6vectorISt6threadSaIS0_EED1Ev,_ZNSt6vectorISt6threadSaIS0_EED2Ev
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv,"axG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv, @function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv:
.LFB5052:
	.cfi_startproc
	endbr64
	movq	(%rdi), %rax
	leaq	16(%rdi), %rdx
	cmpq	%rdx, %rax
	je	.L62
	movq	16(%rdi), %rsi
	movq	%rax, %rdi
	addq	$1, %rsi
	jmp	_ZdlPvm@PLT
	.p2align 4,,10
	.p2align 3
.L62:
	ret
	.cfi_endproc
.LFE5052:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv, .-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	.section	.text._ZNSt10unique_ptrINSt6thread6_StateESt14default_deleteIS1_EED2Ev,"axG",@progbits,_ZNSt10unique_ptrINSt6thread6_StateESt14default_deleteIS1_EED5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt10unique_ptrINSt6thread6_StateESt14default_deleteIS1_EED2Ev
	.type	_ZNSt10unique_ptrINSt6thread6_StateESt14default_deleteIS1_EED2Ev, @function
_ZNSt10unique_ptrINSt6thread6_StateESt14default_deleteIS1_EED2Ev:
.LFB5173:
	.cfi_startproc
	endbr64
	movq	(%rdi), %rdi
	testq	%rdi, %rdi
	je	.L64
	movq	(%rdi), %rax
	jmp	*8(%rax)
	.p2align 4,,10
	.p2align 3
.L64:
	ret
	.cfi_endproc
.LFE5173:
	.size	_ZNSt10unique_ptrINSt6thread6_StateESt14default_deleteIS1_EED2Ev, .-_ZNSt10unique_ptrINSt6thread6_StateESt14default_deleteIS1_EED2Ev
	.weak	_ZNSt10unique_ptrINSt6thread6_StateESt14default_deleteIS1_EED1Ev
	.set	_ZNSt10unique_ptrINSt6thread6_StateESt14default_deleteIS1_EED1Ev,_ZNSt10unique_ptrINSt6thread6_StateESt14default_deleteIS1_EED2Ev
	.section	.rodata._ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_.str1.1,"aMS",@progbits,1
.LC4:
	.string	"vector::_M_realloc_insert"
	.section	.text._ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_,"axG",@progbits,_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_
	.type	_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_, @function
_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_:
.LFB4946:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA4946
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
	subq	$56, %rsp
	.cfi_def_cfa_offset 112
	movq	8(%rdi), %r13
	movq	(%rdi), %rbp
	movq	%rdx, 8(%rsp)
	movabsq	$1152921504606846975, %rdx
	movq	%rcx, 16(%rsp)
	movq	%fs:40, %rax
	movq	%rax, 40(%rsp)
	xorl	%eax, %eax
	movq	%r13, %rax
	subq	%rbp, %rax
	sarq	$3, %rax
	cmpq	%rdx, %rax
	je	.L105
	movq	%rsi, %rcx
	movq	%rdi, %r12
	movq	%rsi, %rbx
	subq	%rbp, %rcx
	cmpq	%r13, %rbp
	je	.L106
	leaq	(%rax,%rax), %r15
	cmpq	%rax, %r15
	jb	.L89
	testq	%r15, %r15
	jne	.L107
	xorl	%r14d, %r14d
.L73:
	leaq	(%r14,%rcx), %rax
	movl	$24, %edi
	movq	$0, (%rax)
	movq	%rax, 24(%rsp)
.LEHB0:
	call	_Znwm@PLT
.LEHE0:
	leaq	16+_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE(%rip), %rsi
	movq	24(%rsp), %rdi
	movq	%rax, 32(%rsp)
	movq	%rsi, (%rax)
	movq	16(%rsp), %rsi
	movl	(%rsi), %edx
	movq	8(%rsp), %rsi
	movl	%edx, 8(%rax)
	leaq	_ZNSt6thread24_M_thread_deps_never_runEv(%rip), %rdx
	movq	%rsi, 16(%rax)
	leaq	32(%rsp), %rsi
	movq	%rsi, 8(%rsp)
.LEHB1:
	call	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE@PLT
.LEHE1:
	movq	32(%rsp), %rdi
	testq	%rdi, %rdi
	je	.L74
	movq	(%rdi), %rax
	call	*8(%rax)
.L74:
	movq	%rbx, %rsi
	movq	%rbp, %rdx
	movq	%r14, %rax
	movq	%r14, %rcx
	subq	%rbp, %rsi
	cmpq	%rbp, %rbx
	je	.L76
	.p2align 4,,10
	.p2align 3
.L79:
	movq	$0, (%rax)
	movq	(%rdx), %rcx
	addq	$8, %rdx
	addq	$8, %rax
	movq	%rcx, -8(%rax)
	cmpq	%rbx, %rdx
	jne	.L79
	leaq	(%r14,%rsi), %rcx
.L76:
	addq	$8, %rcx
	cmpq	%r13, %rbx
	je	.L80
	subq	%rbx, %r13
	movq	%rcx, %rdi
	movq	%rbx, %rsi
	movq	%r13, %rdx
	call	memcpy@PLT
	movq	%rax, %rcx
	addq	%r13, %rcx
.L80:
	testq	%rbp, %rbp
	je	.L81
	movq	16(%r12), %rsi
	movq	%rbp, %rdi
	movq	%rcx, 8(%rsp)
	subq	%rbp, %rsi
	call	_ZdlPvm@PLT
	movq	8(%rsp), %rcx
.L81:
	leaq	(%r14,%r15,8), %rax
	movq	%r14, (%r12)
	movq	%rcx, 8(%r12)
	movq	%rax, 16(%r12)
	movq	40(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L102
	addq	$56, %rsp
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
.L89:
	.cfi_restore_state
	movabsq	$9223372036854775800, %rdi
	movq	%rdx, %r15
.L72:
	movq	%rcx, 24(%rsp)
.LEHB2:
	call	_Znwm@PLT
	movq	24(%rsp), %rcx
	movq	%rax, %r14
	jmp	.L73
	.p2align 4,,10
	.p2align 3
.L106:
	addq	$1, %rax
	jc	.L89
	movabsq	$1152921504606846975, %r15
	cmpq	%r15, %rax
	cmovbe	%rax, %r15
	leaq	0(,%r15,8), %rdi
	jmp	.L72
.L107:
	movabsq	$1152921504606846975, %rax
	cmpq	%rax, %r15
	cmova	%rax, %r15
	leaq	0(,%r15,8), %rdi
	jmp	.L72
.L77:
	movq	8(%rsp), %rdi
	call	_ZNSt10unique_ptrINSt6thread6_StateESt14default_deleteIS1_EED1Ev
	movq	%rbx, %rdi
.L78:
	call	__cxa_begin_catch@PLT
	testq	%r14, %r14
	je	.L108
	leaq	0(,%r15,8), %rsi
	movq	%r14, %rdi
	call	_ZdlPvm@PLT
.L83:
	movq	40(%rsp), %rax
	subq	%fs:40, %rax
	je	.L84
.L102:
	call	__stack_chk_fail@PLT
.L105:
	movq	40(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L102
	leaq	.LC4(%rip), %rdi
	call	_ZSt20__throw_length_errorPKc@PLT
.LEHE2:
.L91:
	endbr64
	movq	%rax, %rdi
	jmp	.L78
.L93:
	endbr64
	movq	%rax, %rbx
	jmp	.L77
.L108:
	movq	24(%rsp), %rax
	cmpq	$0, (%rax)
	je	.L83
	call	_ZSt9terminatev@PLT
.L84:
.LEHB3:
	call	__cxa_rethrow@PLT
.LEHE3:
.L92:
	endbr64
	movq	%rax, %rbx
.L85:
	call	__cxa_end_catch@PLT
	movq	40(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L102
	movq	%rbx, %rdi
.LEHB4:
	call	_Unwind_Resume@PLT
.LEHE4:
	.cfi_endproc
.LFE4946:
	.globl	__gxx_personality_v0
	.section	.gcc_except_table._ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_,"aG",@progbits,_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_,comdat
	.align 4
.LLSDA4946:
	.byte	0xff
	.byte	0x9b
	.uleb128 .LLSDATT4946-.LLSDATTD4946
.LLSDATTD4946:
	.byte	0x1
	.uleb128 .LLSDACSE4946-.LLSDACSB4946
.LLSDACSB4946:
	.uleb128 .LEHB0-.LFB4946
	.uleb128 .LEHE0-.LEHB0
	.uleb128 .L91-.LFB4946
	.uleb128 0x1
	.uleb128 .LEHB1-.LFB4946
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L93-.LFB4946
	.uleb128 0x3
	.uleb128 .LEHB2-.LFB4946
	.uleb128 .LEHE2-.LEHB2
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB3-.LFB4946
	.uleb128 .LEHE3-.LEHB3
	.uleb128 .L92-.LFB4946
	.uleb128 0
	.uleb128 .LEHB4-.LFB4946
	.uleb128 .LEHE4-.LEHB4
	.uleb128 0
	.uleb128 0
.LLSDACSE4946:
	.byte	0x1
	.byte	0
	.byte	0
	.byte	0x7d
	.align 4
	.long	0

.LLSDATT4946:
	.section	.text._ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_,"axG",@progbits,_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_,comdat
	.size	_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_, .-_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_
	.section	.rodata.str1.1
.LC5:
	.string	"%d\n"
.LC6:
	.string	"%.6f\n"
.LC7:
	.string	"%zu %c\n"
	.section	.text.unlikely,"ax",@progbits
.LCOLDB8:
	.section	.text.startup,"ax",@progbits
.LHOTB8:
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB4361:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA4361
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pxor	%xmm0, %xmm0
	leaq	_ZNSt6thread24_M_thread_deps_never_runEv(%rip), %r15
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	leaq	16+_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE(%rip), %r14
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	leaq	_ZL4worki(%rip), %r13
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	xorl	%ebp, %ebp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	xorl	%ebx, %ebx
	subq	$120, %rsp
	.cfi_def_cfa_offset 176
	movq	%fs:40, %rax
	movq	%rax, 104(%rsp)
	xorl	%eax, %eax
	leaq	16(%rsp), %rcx
	movl	$0, 16(%rsp)
	movq	$0, 48(%rsp)
	movq	%rcx, 8(%rsp)
	movaps	%xmm0, 32(%rsp)
	jmp	.L116
	.p2align 4,,10
	.p2align 3
.L145:
	movq	$0, (%rbx)
	movl	$24, %edi
	leaq	32(%rsp), %r12
.LEHB5:
	call	_Znwm@PLT
.LEHE5:
	movq	%r14, (%rax)
	leaq	24(%rsp), %r12
	movq	%r15, %rdx
	movq	%rbx, %rdi
	movl	%ebp, 8(%rax)
	movq	%r12, %rsi
	movq	%r13, 16(%rax)
	movq	%rax, 24(%rsp)
.LEHB6:
	call	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE@PLT
.LEHE6:
	movq	24(%rsp), %rdi
	testq	%rdi, %rdi
	je	.L111
	movq	(%rdi), %rax
	call	*8(%rax)
.L111:
	addq	$8, %rbx
	addl	$1, %ebp
	movq	%rbx, 40(%rsp)
	movl	%ebp, 16(%rsp)
	cmpl	$4, %ebp
	je	.L115
.L146:
	movq	48(%rsp), %rax
.L116:
	cmpq	%rax, %rbx
	jne	.L145
	leaq	32(%rsp), %r12
	movq	8(%rsp), %rcx
	movq	%r13, %rdx
	movq	%rbx, %rsi
	movq	%r12, %rdi
.LEHB7:
	call	_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_
	addl	$1, %ebp
	movq	40(%rsp), %rbx
	movl	%ebp, 16(%rsp)
	cmpl	$4, %ebp
	jne	.L146
.L115:
	movq	32(%rsp), %rbp
	leaq	32(%rsp), %r13
	cmpq	%rbx, %rbp
	je	.L120
	.p2align 4,,10
	.p2align 3
.L119:
	movq	%rbp, %rdi
	movq	%r13, %r12
	call	_ZNSt6thread4joinEv@PLT
	addq	$8, %rbp
	cmpq	%rbp, %rbx
	jne	.L119
.L120:
	leaq	.LC5(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	leaq	32(%rsp), %r12
	movl	_ZL6primes(%rip), %edx
	call	__printf_chk@PLT
	leaq	_ZL4sums(%rip), %rbx
	leaq	.LC6(%rip), %r13
	leaq	32(%rbx), %rbp
	leaq	32(%rsp), %r14
.L121:
	movsd	(%rbx), %xmm0
	movq	%r13, %rsi
	movl	$2, %edi
	movq	%r14, %r12
	movl	$1, %eax
	call	__printf_chk@PLT
.LEHE7:
	addq	$8, %rbx
	cmpq	%rbp, %rbx
	jne	.L121
	leaq	80(%rsp), %rax
	movl	$16, %edi
	movb	$0, 80(%rsp)
	leaq	64(%rsp), %rbx
	movq	%rax, 64(%rsp)
	movq	$0, 72(%rsp)
	movq	$0, 16(%rsp)
.LEHB8:
	call	_Znwm@PLT
.LEHE8:
	movq	%rbx, %xmm1
	leaq	24(%rsp), %r12
	leaq	16+_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEEE(%rip), %rcx
	movq	%rax, 24(%rsp)
	movq	%rcx, %xmm0
	leaq	16(%rsp), %rbp
	leaq	_ZNSt6thread24_M_thread_deps_never_runEv(%rip), %rdx
	movq	%r12, %rsi
	punpcklqdq	%xmm1, %xmm0
	movq	%rbp, %rdi
	movups	%xmm0, (%rax)
.LEHB9:
	call	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE@PLT
.LEHE9:
	movq	%r12, %rdi
	call	_ZNSt10unique_ptrINSt6thread6_StateESt14default_deleteIS1_EED1Ev
	movq	%rbp, %rdi
.LEHB10:
	call	_ZNSt6thread4joinEv@PLT
.LEHE10:
	cmpq	$0, 16(%rsp)
	jne	.L127
	movq	64(%rsp), %rax
	movq	72(%rsp), %rdx
	movl	$2, %edi
	leaq	.LC7(%rip), %rsi
	movsbl	1999(%rax), %ecx
	xorl	%eax, %eax
.LEHB11:
	call	__printf_chk@PLT
.LEHE11:
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	leaq	32(%rsp), %rdi
	call	_ZNSt6vectorISt6threadSaIS0_EED1Ev
	movq	104(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L147
	addq	$120, %rsp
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
.L127:
	.cfi_restore_state
	call	_ZSt9terminatev@PLT
.L147:
	call	__stack_chk_fail@PLT
.L130:
	endbr64
	movq	%rax, %rbx
	jmp	.L114
.L131:
	endbr64
	movq	%rax, %rbp
	jmp	.L126
.L132:
	endbr64
	movq	%rax, %rbp
	jmp	.L124
.L134:
	endbr64
	movq	%rax, %rbp
	jmp	.L123
.L133:
	endbr64
	movq	%rax, %rbx
	jmp	.L113
	.section	.gcc_except_table,"a",@progbits
.LLSDA4361:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE4361-.LLSDACSB4361
.LLSDACSB4361:
	.uleb128 .LEHB5-.LFB4361
	.uleb128 .LEHE5-.LEHB5
	.uleb128 .L130-.LFB4361
	.uleb128 0
	.uleb128 .LEHB6-.LFB4361
	.uleb128 .LEHE6-.LEHB6
	.uleb128 .L133-.LFB4361
	.uleb128 0
	.uleb128 .LEHB7-.LFB4361
	.uleb128 .LEHE7-.LEHB7
	.uleb128 .L130-.LFB4361
	.uleb128 0
	.uleb128 .LEHB8-.LFB4361
	.uleb128 .LEHE8-.LEHB8
	.uleb128 .L132-.LFB4361
	.uleb128 0
	.uleb128 .LEHB9-.LFB4361
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L134-.LFB4361
	.uleb128 0
	.uleb128 .LEHB10-.LFB4361
	.uleb128 .LEHE10-.LEHB10
	.uleb128 .L131-.LFB4361
	.uleb128 0
	.uleb128 .LEHB11-.LFB4361
	.uleb128 .LEHE11-.LEHB11
	.uleb128 .L132-.LFB4361
	.uleb128 0
.LLSDACSE4361:
	.section	.text.startup
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDAC4361
	.type	main.cold, @function
main.cold:
.LFSB4361:
.L123:
	.cfi_def_cfa_offset 176
	.cfi_offset 3, -56
	.cfi_offset 6, -48
	.cfi_offset 12, -40
	.cfi_offset 13, -32
	.cfi_offset 14, -24
	.cfi_offset 15, -16
	movq	%r12, %rdi
	call	_ZNSt10unique_ptrINSt6thread6_StateESt14default_deleteIS1_EED1Ev
.L124:
	movq	%rbx, %rdi
	leaq	32(%rsp), %r12
	movq	%rbp, %rbx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L114:
	movq	%r12, %rdi
	call	_ZNSt6vectorISt6threadSaIS0_EED1Ev
	movq	104(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L148
	movq	%rbx, %rdi
.LEHB12:
	call	_Unwind_Resume@PLT
.LEHE12:
.L126:
	cmpq	$0, 16(%rsp)
	je	.L124
	jmp	.L127
.L113:
	movq	%r12, %rdi
	leaq	32(%rsp), %r12
	call	_ZNSt10unique_ptrINSt6thread6_StateESt14default_deleteIS1_EED1Ev
	jmp	.L114
.L148:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE4361:
	.section	.gcc_except_table
.LLSDAC4361:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSEC4361-.LLSDACSBC4361
.LLSDACSBC4361:
	.uleb128 .LEHB12-.LCOLDB8
	.uleb128 .LEHE12-.LEHB12
	.uleb128 0
	.uleb128 0
.LLSDACSEC4361:
	.section	.text.unlikely
	.section	.text.startup
	.size	main, .-main
	.section	.text.unlikely
	.size	main.cold, .-main.cold
.LCOLDE8:
	.section	.text.startup
.LHOTE8:
	.section	.data.rel.ro,"aw"
	.align 8
	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEEE, @object
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEEE, 24
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEEE:
	.quad	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEEE
	.quad	_ZTINSt6thread6_StateE
	.section	.rodata
	.align 32
	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEEE, @object
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEEE, 67
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEEE:
	.string	"*NSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEEE"
	.weak	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE
	.section	.rodata._ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE,"aG",@progbits,_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE,comdat
	.align 32
	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE, @object
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE, 60
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE:
	.string	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE"
	.weak	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE
	.section	.data.rel.ro._ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE,"awG",@progbits,_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE,comdat
	.align 8
	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE, @object
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE, 24
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE:
	.quad	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE
	.quad	_ZTINSt6thread6_StateE
	.section	.data.rel.ro.local,"aw"
	.align 8
	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEEE, @object
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEEE, 40
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEEE:
	.quad	0
	.quad	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEEE
	.quad	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEED1Ev
	.quad	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEED0Ev
	.quad	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainEUlvE_EEEEE6_M_runEv
	.weak	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE
	.section	.data.rel.ro.local._ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE,"awG",@progbits,_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE,comdat
	.align 8
	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE, @object
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE, 40
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE:
	.quad	0
	.quad	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE
	.quad	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED1Ev
	.quad	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED0Ev
	.quad	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEE6_M_runEv
	.globl	state
	.section	.tbss,"awT",@nobits
	.align 4
	.type	state, @object
	.size	state, 4
state:
	.zero	4
	.local	_ZL4sums
	.comm	_ZL4sums,32,32
	.local	_ZL5sieve
	.comm	_ZL5sieve,32768,32
	.local	_ZL6primes
	.comm	_ZL6primes,4,4
	.local	_ZL4lock
	.comm	_ZL4lock,40,32
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC1:
	.long	-755914244
	.long	1062232653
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
