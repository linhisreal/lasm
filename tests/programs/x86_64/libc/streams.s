	.file	"streams.cpp"
	.text
#APP
	.globl _ZSt21ios_base_library_initv
#NO_APP
	.section	.text._ZNKSt5ctypeIcE8do_widenEc,"axG",@progbits,_ZNKSt5ctypeIcE8do_widenEc,comdat
	.align 2
	.p2align 4
	.weak	_ZNKSt5ctypeIcE8do_widenEc
	.type	_ZNKSt5ctypeIcE8do_widenEc, @function
_ZNKSt5ctypeIcE8do_widenEc:
.LFB1810:
	.cfi_startproc
	endbr64
	movl	%esi, %eax
	ret
	.cfi_endproc
.LFE1810:
	.size	_ZNKSt5ctypeIcE8do_widenEc, .-_ZNKSt5ctypeIcE8do_widenEc
	.section	.text._ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE24_M_get_insert_unique_posERKi.isra.0,"axG",@progbits,_ZNSt3setIiSt4lessIiESaIiEEC5ESt16initializer_listIiERKS1_RKS2_,comdat
	.align 2
	.p2align 4
	.type	_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE24_M_get_insert_unique_posERKi.isra.0, @function
_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE24_M_get_insert_unique_posERKi.isra.0:
.LFB6606:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movl	%esi, %ebp
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	movq	16(%rdi), %rbx
	testq	%rbx, %rbx
	jne	.L4
	jmp	.L17
	.p2align 4,,10
	.p2align 3
.L10:
	movq	%rax, %rbx
.L4:
	movl	32(%rbx), %edx
	movq	24(%rbx), %rax
	cmpl	%ebp, %edx
	cmovg	16(%rbx), %rax
	setg	%cl
	testq	%rax, %rax
	jne	.L10
	movq	%rbx, %rsi
	testb	%cl, %cl
	jne	.L5
.L7:
	xorl	%eax, %eax
	cmpl	%edx, %ebp
	cmovle	%rax, %rsi
	cmovg	%rax, %rbx
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movq	%rbx, %rax
	movq	%rsi, %rdx
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L17:
	.cfi_restore_state
	leaq	8(%rdi), %rbx
.L5:
	cmpq	%rbx, 24(%rdi)
	je	.L12
	movq	%rbx, %rdi
	call	_ZSt18_Rb_tree_decrementPSt18_Rb_tree_node_base@PLT
	movq	%rbx, %rsi
	movl	32(%rax), %edx
	movq	%rax, %rbx
	jmp	.L7
	.p2align 4,,10
	.p2align 3
.L12:
	movq	%rbx, %rsi
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	xorl	%ebx, %ebx
	movq	%rbx, %rax
	movq	%rsi, %rdx
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE6606:
	.size	_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE24_M_get_insert_unique_posERKi.isra.0, .-_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE24_M_get_insert_unique_posERKi.isra.0
	.text
	.align 2
	.p2align 4
	.type	_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc.isra.0, @function
_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc.isra.0:
.LFB6607:
	.cfi_startproc
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	movq	%rdi, %r13
	movq	%rdx, %rdi
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	movq	%rdx, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	movq	%rsi, %rbx
	subq	$8, %rsp
	.cfi_def_cfa_offset 48
	call	strlen@PLT
	movq	%rbx, %rdx
	cmpq	%rbx, %rax
	movq	%rax, %rbp
	cmovbe	%rax, %rdx
	testq	%rdx, %rdx
	je	.L19
	movq	%r12, %rsi
	movq	%r13, %rdi
	call	memcmp@PLT
	testl	%eax, %eax
	jne	.L18
.L19:
	subq	%rbp, %rbx
	movl	$2147483647, %eax
	cmpq	$2147483647, %rbx
	jg	.L18
	cmpq	$-2147483648, %rbx
	movl	$-2147483648, %eax
	cmovge	%ebx, %eax
.L18:
	addq	$8, %rsp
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
	.cfi_endproc
.LFE6607:
	.size	_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc.isra.0, .-_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc.isra.0
	.align 2
	.p2align 4
	.type	_ZNKSt9basic_iosIcSt11char_traitsIcEE5widenEc.isra.0, @function
_ZNKSt9basic_iosIcSt11char_traitsIcEE5widenEc.isra.0:
.LFB6608:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	testq	%rdi, %rdi
	je	.L33
	cmpb	$0, 56(%rdi)
	movq	%rdi, %rbx
	movl	%esi, %ebp
	je	.L29
	movzbl	%sil, %ebp
	movzbl	57(%rdi,%rbp), %eax
.L27:
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
.L29:
	.cfi_restore_state
	call	_ZNKSt5ctypeIcE13_M_widen_initEv@PLT
	movq	(%rbx), %rax
	leaq	_ZNKSt5ctypeIcE8do_widenEc(%rip), %rcx
	movq	48(%rax), %rdx
	movl	%ebp, %eax
	cmpq	%rcx, %rdx
	je	.L27
	popq	%rax
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movsbl	%bpl, %esi
	movq	%rbx, %rdi
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	jmp	*%rdx
.L33:
	.cfi_restore_state
	call	_ZSt16__throw_bad_castv@PLT
	.cfi_endproc
.LFE6608:
	.size	_ZNKSt9basic_iosIcSt11char_traitsIcEE5widenEc.isra.0, .-_ZNKSt9basic_iosIcSt11char_traitsIcEE5widenEc.isra.0
	.align 2
	.p2align 4
	.type	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE8_M_eraseEPSt13_Rb_tree_nodeIS8_E.isra.0, @function
_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE8_M_eraseEPSt13_Rb_tree_nodeIS8_E.isra.0:
.LFB6610:
	.cfi_startproc
	testq	%rdi, %rdi
	je	.L43
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	movq	%rdi, %rbx
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
.L37:
	movq	24(%rbx), %rdi
	movq	%rbx, %rbp
	call	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE8_M_eraseEPSt13_Rb_tree_nodeIS8_E.isra.0
	movq	32(%rbp), %rdi
	leaq	48(%rbp), %rax
	movq	16(%rbx), %rbx
	cmpq	%rax, %rdi
	je	.L36
	movq	48(%rbp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L36:
	movl	$72, %esi
	movq	%rbp, %rdi
	call	_ZdlPvm@PLT
	testq	%rbx, %rbx
	jne	.L37
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L43:
	.cfi_restore 3
	.cfi_restore 6
	ret
	.cfi_endproc
.LFE6610:
	.size	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE8_M_eraseEPSt13_Rb_tree_nodeIS8_E.isra.0, .-_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE8_M_eraseEPSt13_Rb_tree_nodeIS8_E.isra.0
	.align 2
	.p2align 4
	.type	_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE8_M_eraseEPSt13_Rb_tree_nodeIiE.isra.0, @function
_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE8_M_eraseEPSt13_Rb_tree_nodeIiE.isra.0:
.LFB6615:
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
	subq	$40, %rsp
	.cfi_def_cfa_offset 96
	movq	%rdi, 16(%rsp)
	testq	%rdi, %rdi
	je	.L46
.L64:
	movq	16(%rsp), %rax
	movq	24(%rax), %rax
	movq	%rax, 8(%rsp)
	testq	%rax, %rax
	je	.L48
.L63:
	movq	8(%rsp), %rax
	movq	24(%rax), %r14
	testq	%r14, %r14
	je	.L49
.L62:
	movq	24(%r14), %r15
	testq	%r15, %r15
	je	.L50
.L61:
	movq	24(%r15), %rbx
	testq	%rbx, %rbx
	je	.L51
.L60:
	movq	24(%rbx), %r12
	testq	%r12, %r12
	je	.L52
.L59:
	movq	24(%r12), %rbp
	testq	%rbp, %rbp
	je	.L53
.L58:
	movq	24(%rbp), %rdx
	testq	%rdx, %rdx
	je	.L54
.L57:
	movq	24(%rdx), %r13
	testq	%r13, %r13
	je	.L55
.L56:
	movq	24(%r13), %rdi
	movq	%rdx, 24(%rsp)
	call	_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE8_M_eraseEPSt13_Rb_tree_nodeIiE.isra.0
	movq	%r13, %rdi
	movq	16(%r13), %r13
	movl	$40, %esi
	call	_ZdlPvm@PLT
	movq	24(%rsp), %rdx
	testq	%r13, %r13
	jne	.L56
.L55:
	movq	16(%rdx), %r13
	movl	$40, %esi
	movq	%rdx, %rdi
	call	_ZdlPvm@PLT
	testq	%r13, %r13
	je	.L54
	movq	%r13, %rdx
	jmp	.L57
.L52:
	movq	16(%rbx), %rbp
	movl	$40, %esi
	movq	%rbx, %rdi
	call	_ZdlPvm@PLT
	testq	%rbp, %rbp
	je	.L51
	movq	%rbp, %rbx
	jmp	.L60
	.p2align 4,,10
	.p2align 3
.L53:
	movq	16(%r12), %rbp
	movl	$40, %esi
	movq	%r12, %rdi
	call	_ZdlPvm@PLT
	testq	%rbp, %rbp
	je	.L52
	movq	%rbp, %r12
	jmp	.L59
.L51:
	movq	16(%r15), %rbx
	movl	$40, %esi
	movq	%r15, %rdi
	call	_ZdlPvm@PLT
	testq	%rbx, %rbx
	je	.L50
	movq	%rbx, %r15
	jmp	.L61
	.p2align 4,,10
	.p2align 3
.L54:
	movq	16(%rbp), %rdx
	movl	$40, %esi
	movq	%rbp, %rdi
	movq	%rdx, 24(%rsp)
	call	_ZdlPvm@PLT
	movq	24(%rsp), %rdx
	testq	%rdx, %rdx
	je	.L53
	movq	%rdx, %rbp
	jmp	.L58
.L50:
	movq	16(%r14), %rbx
	movl	$40, %esi
	movq	%r14, %rdi
	call	_ZdlPvm@PLT
	testq	%rbx, %rbx
	je	.L49
	movq	%rbx, %r14
	jmp	.L62
.L49:
	movq	8(%rsp), %rdi
	movl	$40, %esi
	movq	16(%rdi), %rbx
	call	_ZdlPvm@PLT
	testq	%rbx, %rbx
	je	.L48
	movq	%rbx, 8(%rsp)
	jmp	.L63
.L48:
	movq	16(%rsp), %rdi
	movl	$40, %esi
	movq	16(%rdi), %rbx
	call	_ZdlPvm@PLT
	testq	%rbx, %rbx
	je	.L46
	movq	%rbx, 16(%rsp)
	jmp	.L64
.L46:
	addq	$40, %rsp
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
	.cfi_endproc
.LFE6615:
	.size	_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE8_M_eraseEPSt13_Rb_tree_nodeIiE.isra.0, .-_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE8_M_eraseEPSt13_Rb_tree_nodeIiE.isra.0
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	", "
	.text
	.p2align 4
	.globl	_ZlsRSoRK1P
	.type	_ZlsRSoRK1P, @function
_ZlsRSoRK1P:
.LFB5128:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	subq	$40, %rsp
	.cfi_def_cfa_offset 64
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	movq	(%rdi), %rax
	movb	$40, 23(%rsp)
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rdi,%rax)
	je	.L103
	leaq	23(%rsp), %rsi
	movl	$1, %edx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	movq	%rax, %rdi
.L104:
	movl	0(%rbp), %esi
	call	_ZNSolsEi@PLT
	movl	$2, %edx
	leaq	.LC0(%rip), %rsi
	movq	%rax, %rdi
	movq	%rax, %rbx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	movl	4(%rbp), %esi
	movq	%rbx, %rdi
	call	_ZNSolsEi@PLT
	movb	$41, 23(%rsp)
	movq	%rax, %rbx
	movq	(%rax), %rax
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rbx,%rax)
	je	.L105
	movq	%rbx, %rdi
	leaq	23(%rsp), %rsi
	movl	$1, %edx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	movq	%rax, %rbx
.L102:
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L109
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movq	%rbx, %rax
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L103:
	.cfi_restore_state
	movl	$40, %esi
	movq	%rdi, 8(%rsp)
	call	_ZNSo3putEc@PLT
	movq	8(%rsp), %rdi
	jmp	.L104
	.p2align 4,,10
	.p2align 3
.L105:
	movl	$41, %esi
	movq	%rbx, %rdi
	call	_ZNSo3putEc@PLT
	jmp	.L102
.L109:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE5128:
	.size	_ZlsRSoRK1P, .-_ZlsRSoRK1P
	.section	.text._ZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PmS9_,"axG",@progbits,_ZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PmS9_,comdat
	.p2align 4
	.weak	_ZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PmS9_
	.type	_ZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PmS9_, @function
_ZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PmS9_:
.LFB5210:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA5210
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movq	%rdi, %r15
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	movl	%r8d, %r13d
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	movq	%rcx, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	movq	%rdx, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$40, %rsp
	.cfi_def_cfa_offset 96
	movq	%rsi, 8(%rsp)
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	call	__errno_location@PLT
	leaq	16(%rsp), %rsi
	movl	%r13d, %edx
	movq	%rbp, %rdi
	movl	(%rax), %r14d
	movq	%rax, %rbx
	movl	$0, (%rax)
.LEHB0:
	call	*%r15
	movq	16(%rsp), %rcx
	cmpq	%rbp, %rcx
	je	.L132
	movl	(%rbx), %esi
	cmpl	$34, %esi
	je	.L113
	movl	$2147483648, %edx
	addq	%rax, %rdx
	shrq	$32, %rdx
	jne	.L113
	testq	%r12, %r12
	je	.L116
	subq	%rbp, %rcx
	movq	%rcx, (%r12)
.L116:
	testl	%esi, %esi
	je	.L133
.L110:
	movq	24(%rsp), %rdx
	subq	%fs:40, %rdx
	jne	.L131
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
.L133:
	.cfi_restore_state
	movl	%r14d, (%rbx)
	jmp	.L110
.L113:
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L131
	movq	8(%rsp), %rdi
	call	_ZSt20__throw_out_of_rangePKc@PLT
.L132:
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L131
	movq	8(%rsp), %rdi
	call	_ZSt24__throw_invalid_argumentPKc@PLT
.LEHE0:
.L118:
	cmpl	$0, (%rbx)
	je	.L134
.L119:
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	je	.L120
.L131:
	call	__stack_chk_fail@PLT
.L122:
	endbr64
	movq	%rax, %rdi
	jmp	.L118
.L134:
	movl	%r14d, (%rbx)
	jmp	.L119
.L120:
.LEHB1:
	call	_Unwind_Resume@PLT
.LEHE1:
	.cfi_endproc
.LFE5210:
	.globl	__gxx_personality_v0
	.section	.gcc_except_table._ZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PmS9_,"aG",@progbits,_ZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PmS9_,comdat
.LLSDA5210:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE5210-.LLSDACSB5210
.LLSDACSB5210:
	.uleb128 .LEHB0-.LFB5210
	.uleb128 .LEHE0-.LEHB0
	.uleb128 .L122-.LFB5210
	.uleb128 0
	.uleb128 .LEHB1-.LFB5210
	.uleb128 .LEHE1-.LEHB1
	.uleb128 0
	.uleb128 0
.LLSDACSE5210:
	.section	.text._ZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PmS9_,"axG",@progbits,_ZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PmS9_,comdat
	.size	_ZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PmS9_, .-_ZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PmS9_
	.section	.text._ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_mPKS8_P13__va_list_tagEmSB_z,"axG",@progbits,_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_mPKS8_P13__va_list_tagEmSB_z,comdat
	.p2align 4
	.weak	_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_mPKS8_P13__va_list_tagEmSB_z
	.type	_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_mPKS8_P13__va_list_tagEmSB_z, @function
_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_mPKS8_P13__va_list_tagEmSB_z:
.LFB5308:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsi, %r10
	movq	%rdx, %rsi
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	.cfi_offset 13, -24
	.cfi_offset 12, -32
	.cfi_offset 3, -40
	movq	%rdi, %rbx
	movq	%rcx, %rdi
	subq	$232, %rsp
	movq	%r8, -176(%rbp)
	movq	%r9, -168(%rbp)
	testb	%al, %al
	je	.L136
	movaps	%xmm0, -160(%rbp)
	movaps	%xmm1, -144(%rbp)
	movaps	%xmm2, -128(%rbp)
	movaps	%xmm3, -112(%rbp)
	movaps	%xmm4, -96(%rbp)
	movaps	%xmm5, -80(%rbp)
	movaps	%xmm6, -64(%rbp)
	movaps	%xmm7, -48(%rbp)
.L136:
	movq	%fs:40, %rax
	movq	%rax, -216(%rbp)
	xorl	%eax, %eax
	leaq	23(%rsi), %rax
	movq	%rsp, %rcx
	movq	%rax, %rdx
	andq	$-4096, %rax
	subq	%rax, %rcx
	andq	$-16, %rdx
	cmpq	%rcx, %rsp
	je	.L138
.L152:
	subq	$4096, %rsp
	orq	$0, 4088(%rsp)
	cmpq	%rcx, %rsp
	jne	.L152
.L138:
	andl	$4095, %edx
	subq	%rdx, %rsp
	testq	%rdx, %rdx
	jne	.L153
.L139:
	leaq	16(%rbp), %rax
	leaq	15(%rsp), %r13
	movq	%rdi, %rdx
	movl	$32, -240(%rbp)
	movq	%rax, -232(%rbp)
	andq	$-16, %r13
	leaq	-208(%rbp), %rax
	leaq	-240(%rbp), %rcx
	movq	%r13, %rdi
	movq	%rax, -224(%rbp)
	movl	$48, -236(%rbp)
	call	*%r10
	leaq	16(%rbx), %rdi
	movq	$0, 8(%rbx)
	movslq	%eax, %r12
	movq	%rdi, (%rbx)
	movq	%r12, -248(%rbp)
	cmpq	$15, %r12
	ja	.L154
	cmpq	$1, %r12
	jne	.L142
	movzbl	0(%r13), %eax
	movb	%al, 16(%rbx)
.L143:
	movq	%r12, 8(%rbx)
	movb	$0, (%rdi,%r12)
	movq	-216(%rbp), %rax
	subq	%fs:40, %rax
	jne	.L155
	leaq	-24(%rbp), %rsp
	movq	%rbx, %rax
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
	.p2align 4,,10
	.p2align 3
.L142:
	.cfi_restore_state
	testq	%r12, %r12
	je	.L143
	jmp	.L141
	.p2align 4,,10
	.p2align 3
.L154:
	movq	%rbx, %rdi
	leaq	-248(%rbp), %rsi
	xorl	%edx, %edx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@PLT
	movq	%rax, (%rbx)
	movq	%rax, %rdi
	movq	-248(%rbp), %rax
	movq	%rax, 16(%rbx)
.L141:
	movq	%r12, %rdx
	movq	%r13, %rsi
	call	memcpy@PLT
	movq	-248(%rbp), %r12
	movq	(%rbx), %rdi
	jmp	.L143
	.p2align 4,,10
	.p2align 3
.L153:
	orq	$0, -8(%rsp,%rdx)
	jmp	.L139
.L155:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE5308:
	.size	_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_mPKS8_P13__va_list_tagEmSB_z, .-_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_mPKS8_P13__va_list_tagEmSB_z
	.section	.rodata._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_.str1.8,"aMS",@progbits,1
	.align 8
.LC1:
	.string	"basic_string: construction from null is not valid"
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_,"axG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC5IS3_EEPKcRKS3_,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_, @function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_:
.LFB5523:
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
	je	.L169
	movq	%rdi, %rbx
	movq	%rsi, %rdi
	movq	%rsi, %r12
	call	strlen@PLT
	movq	%rax, (%rsp)
	movq	%rax, %rbp
	cmpq	$15, %rax
	ja	.L170
	cmpq	$1, %rax
	jne	.L161
	movzbl	(%r12), %edx
	movb	%dl, 16(%rbx)
.L162:
	movq	%rax, 8(%rbx)
	movb	$0, 0(%r13,%rax)
	movq	8(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L168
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
.L161:
	.cfi_restore_state
	testq	%rax, %rax
	je	.L162
	jmp	.L160
	.p2align 4,,10
	.p2align 3
.L170:
	movq	%rsp, %rsi
	xorl	%edx, %edx
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@PLT
	movq	%rax, (%rbx)
	movq	%rax, %r13
	movq	(%rsp), %rax
	movq	%rax, 16(%rbx)
.L160:
	movq	%r13, %rdi
	movq	%rbp, %rdx
	movq	%r12, %rsi
	call	memcpy@PLT
	movq	(%rsp), %rax
	movq	(%rbx), %r13
	jmp	.L162
.L168:
	call	__stack_chk_fail@PLT
.L169:
	movq	8(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L168
	leaq	.LC1(%rip), %rdi
	call	_ZSt19__throw_logic_errorPKc@PLT
	.cfi_endproc
.LFE5523:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_, .-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_
	.set	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_
	.section	.text._ZNSt3setIiSt4lessIiESaIiEEC2ESt16initializer_listIiERKS1_RKS2_,"axG",@progbits,_ZNSt3setIiSt4lessIiESaIiEEC5ESt16initializer_listIiERKS1_RKS2_,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt3setIiSt4lessIiESaIiEEC2ESt16initializer_listIiERKS1_RKS2_
	.type	_ZNSt3setIiSt4lessIiESaIiEEC2ESt16initializer_listIiERKS1_RKS2_, @function
_ZNSt3setIiSt4lessIiESaIiEEC2ESt16initializer_listIiERKS1_RKS2_:
.LFB5567:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA5567
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	leaq	(%rsi,%rdx,4), %rax
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	leaq	8(%rdi), %r14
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
	subq	$24, %rsp
	.cfi_def_cfa_offset 80
	movl	$0, 8(%rdi)
	movq	$0, 16(%rdi)
	movq	%r14, 24(%rdi)
	movq	%r14, 32(%rdi)
	movq	$0, 40(%rdi)
	movq	%rax, 8(%rsp)
	cmpq	%rsi, %rax
	je	.L171
	movq	%rdi, %r12
	movq	%rsi, %rbx
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L177:
	movl	(%rbx), %r15d
	testq	%rax, %rax
	je	.L173
	movq	32(%r12), %rbp
	cmpl	32(%rbp), %r15d
	jg	.L179
	.p2align 4,,10
	.p2align 3
.L173:
	movl	%r15d, %esi
	movq	%r12, %rdi
	call	_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE24_M_get_insert_unique_posERKi.isra.0
	movq	%rdx, %rbp
	testq	%rdx, %rdx
	je	.L175
	testq	%rax, %rax
	setne	%al
.L174:
	cmpq	%rbp, %r14
	sete	%r13b
	orb	%al, %r13b
	je	.L188
.L176:
	movl	$40, %edi
.LEHB2:
	call	_Znwm@PLT
.LEHE2:
	movq	%rax, %rsi
	movl	(%rbx), %eax
	movzbl	%r13b, %edi
	movq	%r14, %rcx
	movq	%rbp, %rdx
	movl	%eax, 32(%rsi)
	call	_ZSt29_Rb_tree_insert_and_rebalancebPSt18_Rb_tree_node_baseS0_RS_@PLT
	addq	$1, 40(%r12)
.L175:
	addq	$4, %rbx
	cmpq	%rbx, 8(%rsp)
	je	.L171
	movq	40(%r12), %rax
	jmp	.L177
	.p2align 4,,10
	.p2align 3
.L171:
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
.L188:
	.cfi_restore_state
	cmpl	32(%rbp), %r15d
	setl	%r13b
	jmp	.L176
	.p2align 4,,10
	.p2align 3
.L179:
	xorl	%eax, %eax
	jmp	.L174
.L180:
	endbr64
	movq	%rax, %rbx
.L178:
	movq	16(%r12), %rdi
	call	_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE8_M_eraseEPSt13_Rb_tree_nodeIiE.isra.0
	movq	%rbx, %rdi
.LEHB3:
	call	_Unwind_Resume@PLT
.LEHE3:
	.cfi_endproc
.LFE5567:
	.section	.gcc_except_table._ZNSt3setIiSt4lessIiESaIiEEC2ESt16initializer_listIiERKS1_RKS2_,"aG",@progbits,_ZNSt3setIiSt4lessIiESaIiEEC5ESt16initializer_listIiERKS1_RKS2_,comdat
.LLSDA5567:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE5567-.LLSDACSB5567
.LLSDACSB5567:
	.uleb128 .LEHB2-.LFB5567
	.uleb128 .LEHE2-.LEHB2
	.uleb128 .L180-.LFB5567
	.uleb128 0
	.uleb128 .LEHB3-.LFB5567
	.uleb128 .LEHE3-.LEHB3
	.uleb128 0
	.uleb128 0
.LLSDACSE5567:
	.section	.text._ZNSt3setIiSt4lessIiESaIiEEC2ESt16initializer_listIiERKS1_RKS2_,"axG",@progbits,_ZNSt3setIiSt4lessIiESaIiEEC5ESt16initializer_listIiERKS1_RKS2_,comdat
	.size	_ZNSt3setIiSt4lessIiESaIiEEC2ESt16initializer_listIiERKS1_RKS2_, .-_ZNSt3setIiSt4lessIiESaIiEEC2ESt16initializer_listIiERKS1_RKS2_
	.weak	_ZNSt3setIiSt4lessIiESaIiEEC1ESt16initializer_listIiERKS1_RKS2_
	.set	_ZNSt3setIiSt4lessIiESaIiEEC1ESt16initializer_listIiERKS1_RKS2_,_ZNSt3setIiSt4lessIiESaIiEEC2ESt16initializer_listIiERKS1_RKS2_
	.section	.text._ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEED2Ev,"axG",@progbits,_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEED5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEED2Ev
	.type	_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEED2Ev, @function
_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEED2Ev:
.LFB5593:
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
	movq	16(%rdi), %rbp
	testq	%rbp, %rbp
	je	.L190
	.p2align 4,,10
	.p2align 3
.L192:
	movq	%rbp, %rbx
	movq	0(%rbp), %rbp
	movq	8(%rbx), %rdi
	leaq	24(%rbx), %rax
	cmpq	%rax, %rdi
	je	.L191
	movq	24(%rbx), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L191:
	movl	$56, %esi
	movq	%rbx, %rdi
	call	_ZdlPvm@PLT
	testq	%rbp, %rbp
	jne	.L192
.L190:
	movq	8(%r12), %rax
	movq	(%r12), %rdi
	xorl	%esi, %esi
	addq	$48, %r12
	leaq	0(,%rax,8), %rdx
	call	memset@PLT
	movq	-48(%r12), %rdi
	movq	-40(%r12), %rsi
	movq	$0, -24(%r12)
	movq	$0, -32(%r12)
	cmpq	%r12, %rdi
	je	.L189
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	salq	$3, %rsi
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	jmp	_ZdlPvm@PLT
	.p2align 4,,10
	.p2align 3
.L189:
	.cfi_restore_state
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE5593:
	.size	_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEED2Ev, .-_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEED2Ev
	.weak	_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEED1Ev
	.set	_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEED1Ev,_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEED2Ev
	.section	.text._ZNSt7__cxx114listIiSaIiEE4sortEv,"axG",@progbits,_ZNSt7__cxx114listIiSaIiEE4sortEv,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt7__cxx114listIiSaIiEE4sortEv
	.type	_ZNSt7__cxx114listIiSaIiEE4sortEv, @function
_ZNSt7__cxx114listIiSaIiEE4sortEv:
.LFB5612:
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
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$1080, %rsp
	.cfi_def_cfa_offset 1136
	movq	(%rdi), %rbx
	movq	%rdi, (%rsp)
	movq	%fs:40, %rax
	movq	%rax, 1064(%rsp)
	xorl	%eax, %eax
	cmpq	%rdi, %rbx
	je	.L199
	cmpq	(%rbx), %rdi
	je	.L199
	leaq	32(%rsp), %rax
	leaq	16(%rsp), %r14
	movq	%r14, %xmm0
	movq	%rax, 8(%rsp)
	movq	%rax, %rdx
	movq	%rax, %r12
	punpcklqdq	%xmm0, %xmm0
	leaq	1056(%rsp), %rcx
	movaps	%xmm0, 16(%rsp)
	.p2align 4,,10
	.p2align 3
.L201:
	movq	%rdx, %xmm0
	addq	$16, %rdx
	punpcklqdq	%xmm0, %xmm0
	movaps	%xmm0, -16(%rdx)
	cmpq	%rcx, %rdx
	jne	.L201
	movq	8(%rsp), %rbp
	.p2align 4,,10
	.p2align 3
.L213:
	movq	(%rbx), %rdx
	movq	%rbx, %rsi
	movq	%r14, %rdi
	call	_ZNSt8__detail15_List_node_base11_M_transferEPS0_S1_@PLT
	movq	8(%rsp), %rax
	cmpq	%rax, %rbp
	je	.L246
	movq	%rax, %r15
	.p2align 4,,10
	.p2align 3
.L210:
	movq	(%r15), %rbx
	cmpq	%r15, %rbx
	je	.L203
	movq	16(%rsp), %rsi
	jmp	.L248
	.p2align 4,,10
	.p2align 3
.L206:
	movq	(%rbx), %rbx
	cmpq	%r15, %rbx
	je	.L225
.L248:
	cmpq	%r14, %rsi
	je	.L205
	movl	16(%rbx), %eax
	cmpl	%eax, 16(%rsi)
	jge	.L206
	movq	(%rsi), %r13
	movq	%rbx, %rdi
	movq	%r13, %rdx
	call	_ZNSt8__detail15_List_node_base11_M_transferEPS0_S1_@PLT
	movq	%r13, %rsi
	cmpq	%r15, %rbx
	jne	.L248
.L225:
	cmpq	%r14, %rsi
	je	.L205
	movq	%r14, %rdx
	movq	%r15, %rdi
	call	_ZNSt8__detail15_List_node_base11_M_transferEPS0_S1_@PLT
.L205:
	movq	%r15, %rsi
	movq	%r14, %rdi
	addq	$16, %r15
	call	_ZNSt8__detail15_List_node_base4swapERS0_S1_@PLT
	cmpq	%r15, %rbp
	jne	.L210
.L246:
	movq	%rbp, %rsi
	movq	%r14, %rdi
	call	_ZNSt8__detail15_List_node_base4swapERS0_S1_@PLT
.L222:
	addq	$16, %rbp
.L212:
	movq	(%rsp), %rax
	movq	(%rax), %rbx
	cmpq	%rbx, %rax
	jne	.L213
	leaq	48(%rsp), %r14
	cmpq	%r14, %rbp
	je	.L221
	.p2align 4,,10
	.p2align 3
.L214:
	movq	(%r12), %rsi
	movq	(%r14), %r13
	cmpq	%r12, %rsi
	je	.L215
	cmpq	%r14, %r13
	jne	.L218
	jmp	.L215
	.p2align 4,,10
	.p2align 3
.L216:
	movq	0(%r13), %r13
	cmpq	%r14, %r13
	je	.L215
.L249:
	cmpq	%r12, %rsi
	je	.L215
.L218:
	movl	16(%r13), %eax
	cmpl	%eax, 16(%rsi)
	jge	.L216
	movq	(%rsi), %r15
	movq	%r13, %rdi
	movq	%r15, %rdx
	call	_ZNSt8__detail15_List_node_base11_M_transferEPS0_S1_@PLT
	movq	%r15, %rsi
	cmpq	%r14, %r13
	jne	.L249
	.p2align 4,,10
	.p2align 3
.L215:
	cmpq	%rsi, %r12
	je	.L220
	movq	%r12, %rdx
	movq	%r14, %rdi
	call	_ZNSt8__detail15_List_node_base11_M_transferEPS0_S1_@PLT
.L220:
	addq	$16, %r14
	addq	$16, %r12
	cmpq	%r14, %rbp
	jne	.L214
.L221:
	leaq	-16(%rbp), %rdi
	movq	%rbx, %rsi
	call	_ZNSt8__detail15_List_node_base4swapERS0_S1_@PLT
.L199:
	movq	1064(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L250
	addq	$1080, %rsp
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
.L203:
	.cfi_restore_state
	movq	%r15, %rsi
	movq	%r14, %rdi
	call	_ZNSt8__detail15_List_node_base4swapERS0_S1_@PLT
	cmpq	%r15, %rbp
	jne	.L212
	jmp	.L222
.L250:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE5612:
	.size	_ZNSt7__cxx114listIiSaIiEE4sortEv, .-_ZNSt7__cxx114listIiSaIiEE4sortEv
	.section	.text._ZStlsIcSt11char_traitsIcELm8EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE,"axG",@progbits,_ZStlsIcSt11char_traitsIcELm8EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE,comdat
	.p2align 4
	.weak	_ZStlsIcSt11char_traitsIcELm8EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE
	.type	_ZStlsIcSt11char_traitsIcELm8EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE, @function
_ZStlsIcSt11char_traitsIcELm8EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE:
.LFB5657:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA5657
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
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	movq	%rsi, %rbx
	subq	$88, %rsp
	.cfi_def_cfa_offset 144
	movq	%fs:40, %rax
	movq	%rax, 72(%rsp)
	xorl	%eax, %eax
	movq	(%rdi), %rax
	movb	$0, 48(%rsp)
	leaq	24(%rsp), %r12
	movq	$0, 40(%rsp)
	leaq	48(%rsp), %r13
	movq	-24(%rax), %rsi
	movq	%r13, 32(%rsp)
	addq	%rdi, %rsi
	movq	%r12, %rdi
	addq	$208, %rsi
	call	_ZNSt6localeC1ERKS_@PLT
	leaq	_ZNSt5ctypeIcE2idE(%rip), %rdi
	call	_ZNKSt6locale2id5_M_idEv@PLT
	movq	%rax, %rdx
	movq	24(%rsp), %rax
	movq	8(%rax), %rax
	movq	(%rax,%rdx,8), %r14
	testq	%r14, %r14
	je	.L252
	movq	%r12, %rdi
	call	_ZNSt6localeD1Ev@PLT
	cmpb	$0, 56(%r14)
	je	.L282
	movzbl	106(%r14), %r12d
.L256:
	movsbl	105(%r14), %r8d
.L259:
	leaq	32(%rsp), %r15
	movq	40(%rsp), %rdx
	movl	$8, %ecx
	xorl	%esi, %esi
	movq	%r15, %rdi
.LEHB4:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE14_M_replace_auxEmmmc@PLT
	movq	(%rbx), %rax
	testq	%rax, %rax
	jne	.L260
	.p2align 4,,10
	.p2align 3
.L262:
	movq	40(%rsp), %rdx
	movq	32(%rsp), %rsi
	movq	%rbp, %rdi
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	movq	32(%rsp), %rdi
	cmpq	%r13, %rdi
	je	.L251
	movq	%rax, 8(%rsp)
	movq	48(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
	movq	8(%rsp), %rax
.L251:
	movq	72(%rsp), %rdx
	subq	%fs:40, %rdx
	jne	.L281
	addq	$88, %rsp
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
.L260:
	.cfi_restore_state
	rep bsfq	%rax, %rax
	movslq	%eax, %rcx
	cmpl	$7, %eax
	jg	.L262
	movl	$7, %esi
	.p2align 4,,10
	.p2align 3
.L263:
	movq	32(%rsp), %rdx
	movq	%rsi, %rax
	subq	%rcx, %rax
	addq	$1, %rcx
	movb	%r12b, (%rdx,%rax)
	movq	(%rbx), %rax
	shrq	%cl, %rax
	testq	%rax, %rax
	je	.L262
	rep bsfq	%rax, %rax
	cltq
	addq	%rax, %rcx
	cmpq	$7, %rcx
	jbe	.L263
	jmp	.L262
	.p2align 4,,10
	.p2align 3
.L282:
	movq	%r14, %rdi
	leaq	32(%rsp), %r15
	call	_ZNKSt5ctypeIcE13_M_widen_initEv@PLT
	movq	(%r14), %rax
	leaq	_ZNKSt5ctypeIcE8do_widenEc(%rip), %rdx
	movl	$49, %r12d
	movq	48(%rax), %rax
	cmpq	%rdx, %rax
	jne	.L283
.L257:
	cmpb	$0, 56(%r14)
	jne	.L256
	movq	%r14, %rdi
	leaq	32(%rsp), %r15
	call	_ZNKSt5ctypeIcE13_M_widen_initEv@PLT
	movq	(%r14), %rax
	leaq	_ZNKSt5ctypeIcE8do_widenEc(%rip), %rdx
	movl	$48, %r8d
	movq	48(%rax), %rax
	cmpq	%rdx, %rax
	je	.L259
	movl	$48, %esi
	movq	%r14, %rdi
	call	*%rax
	movsbl	%al, %r8d
	jmp	.L259
	.p2align 4,,10
	.p2align 3
.L283:
	movl	$49, %esi
	movq	%r14, %rdi
	call	*%rax
.LEHE4:
	movl	%eax, %r12d
	jmp	.L257
.L265:
	movq	%r12, %rdi
	leaq	32(%rsp), %r15
	call	_ZNSt6localeD1Ev@PLT
.L266:
	movq	%r15, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	72(%rsp), %rax
	subq	%fs:40, %rax
	je	.L267
.L281:
	call	__stack_chk_fail@PLT
.L252:
	movq	72(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L281
.LEHB5:
	call	_ZSt16__throw_bad_castv@PLT
.LEHE5:
.L272:
	endbr64
	movq	%rax, %rbx
	jmp	.L266
.L271:
	endbr64
	movq	%rax, %rbx
	jmp	.L265
.L267:
	movq	%rbx, %rdi
.LEHB6:
	call	_Unwind_Resume@PLT
.LEHE6:
	.cfi_endproc
.LFE5657:
	.section	.gcc_except_table._ZStlsIcSt11char_traitsIcELm8EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE,"aG",@progbits,_ZStlsIcSt11char_traitsIcELm8EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE,comdat
.LLSDA5657:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE5657-.LLSDACSB5657
.LLSDACSB5657:
	.uleb128 .LEHB4-.LFB5657
	.uleb128 .LEHE4-.LEHB4
	.uleb128 .L272-.LFB5657
	.uleb128 0
	.uleb128 .LEHB5-.LFB5657
	.uleb128 .LEHE5-.LEHB5
	.uleb128 .L271-.LFB5657
	.uleb128 0
	.uleb128 .LEHB6-.LFB5657
	.uleb128 .LEHE6-.LEHB6
	.uleb128 0
	.uleb128 0
.LLSDACSE5657:
	.section	.text._ZStlsIcSt11char_traitsIcELm8EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE,"axG",@progbits,_ZStlsIcSt11char_traitsIcELm8EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE,comdat
	.size	_ZStlsIcSt11char_traitsIcELm8EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE, .-_ZStlsIcSt11char_traitsIcELm8EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE
	.section	.text._ZNSt7__cxx1110_List_baseIiSaIiEE8_M_clearEv,"axG",@progbits,_ZNSt7__cxx1110_List_baseIiSaIiEE8_M_clearEv,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt7__cxx1110_List_baseIiSaIiEE8_M_clearEv
	.type	_ZNSt7__cxx1110_List_baseIiSaIiEE8_M_clearEv, @function
_ZNSt7__cxx1110_List_baseIiSaIiEE8_M_clearEv:
.LFB5913:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	movq	(%rdi), %rbx
	cmpq	%rdi, %rbx
	je	.L284
	movq	%rdi, %rbp
	.p2align 4,,10
	.p2align 3
.L286:
	movq	%rbx, %rdi
	movq	(%rbx), %rbx
	movl	$24, %esi
	call	_ZdlPvm@PLT
	cmpq	%rbp, %rbx
	jne	.L286
.L284:
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE5913:
	.size	_ZNSt7__cxx1110_List_baseIiSaIiEE8_M_clearEv, .-_ZNSt7__cxx1110_List_baseIiSaIiEE8_M_clearEv
	.section	.text._ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE11equal_rangeERS7_,"axG",@progbits,_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE11equal_rangeERS7_,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE11equal_rangeERS7_
	.type	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE11equal_rangeERS7_, @function
_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE11equal_rangeERS7_:
.LFB6114:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	leaq	8(%rdi), %rax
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
	subq	$40, %rsp
	.cfi_def_cfa_offset 96
	movq	16(%rdi), %rbx
	movq	%rax, 16(%rsp)
	testq	%rbx, %rbx
	je	.L290
	movq	(%rsi), %rax
	movq	8(%rsi), %rbp
	movl	$2147483648, %r14d
	movq	%rax, 8(%rsp)
	jmp	.L316
	.p2align 4,,10
	.p2align 3
.L343:
	movq	32(%rbx), %r13
	movq	8(%rsp), %rsi
	movq	%r12, %rdx
	movq	%r13, %rdi
	call	memcmp@PLT
	testl	%eax, %eax
	jne	.L342
	movq	%r15, %rax
	subq	%rbp, %rax
	cmpq	%r14, %rax
	jge	.L295
	movabsq	$-2147483649, %rcx
	cmpq	%rcx, %rax
	jle	.L294
	testl	%eax, %eax
	jns	.L295
.L294:
	movq	24(%rbx), %rbx
	testq	%rbx, %rbx
	je	.L290
.L316:
	movq	40(%rbx), %r15
	movq	%rbp, %r12
	cmpq	%rbp, %r15
	cmovbe	%r15, %r12
	testq	%r12, %r12
	jne	.L343
	movq	%r15, %rax
	subq	%rbp, %rax
	cmpq	%r14, %rax
	jge	.L296
	movabsq	$-2147483649, %rcx
	cmpq	%rcx, %rax
	jle	.L294
	testl	%eax, %eax
	js	.L294
.L296:
	movq	%rbp, %rax
	subq	%r15, %rax
	cmpq	%r14, %rax
	jge	.L299
.L344:
	movabsq	$-2147483649, %rcx
	cmpq	%rcx, %rax
	jle	.L300
.L298:
	testl	%eax, %eax
	jns	.L299
.L300:
	movq	%rbx, 16(%rsp)
	movq	16(%rbx), %rbx
	testq	%rbx, %rbx
	jne	.L316
.L290:
	movq	16(%rsp), %rbx
.L324:
	movq	16(%rsp), %rdx
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	movq	%rbx, %rax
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
.L342:
	.cfi_restore_state
	js	.L294
.L295:
	movq	8(%rsp), %rdi
	movq	%r12, %rdx
	movq	%r13, %rsi
	call	memcmp@PLT
	testl	%eax, %eax
	jne	.L298
	movq	%rbp, %rax
	subq	%r15, %rax
	cmpq	%r14, %rax
	jl	.L344
.L299:
	movq	24(%rbx), %r14
	movq	16(%rbx), %r15
	testq	%r14, %r14
	je	.L301
	movabsq	$-2147483649, %r12
	movl	$2147483648, %r13d
	jmp	.L307
	.p2align 4,,10
	.p2align 3
.L305:
	movq	%r14, 16(%rsp)
	movq	16(%r14), %r14
	testq	%r14, %r14
	je	.L301
.L307:
	movq	40(%r14), %r9
	cmpq	%r9, %rbp
	movq	%r9, %rdx
	cmovbe	%rbp, %rdx
	testq	%rdx, %rdx
	je	.L302
	movq	32(%r14), %rsi
	movq	8(%rsp), %rdi
	movq	%r9, 24(%rsp)
	call	memcmp@PLT
	movq	24(%rsp), %r9
	testl	%eax, %eax
	jne	.L303
.L302:
	movq	%rbp, %rax
	subq	%r9, %rax
	cmpq	%r13, %rax
	jge	.L304
	cmpq	%r12, %rax
	jle	.L305
.L303:
	testl	%eax, %eax
	js	.L305
.L304:
	movq	24(%r14), %r14
	testq	%r14, %r14
	jne	.L307
.L301:
	testq	%r15, %r15
	je	.L324
	movabsq	$-2147483649, %r12
	movl	$2147483648, %r13d
	jmp	.L314
	.p2align 4,,10
	.p2align 3
.L312:
	movq	24(%r15), %r15
.L313:
	testq	%r15, %r15
	je	.L324
.L314:
	movq	40(%r15), %r14
	cmpq	%r14, %rbp
	movq	%r14, %rdx
	cmovbe	%rbp, %rdx
	testq	%rdx, %rdx
	je	.L309
	movq	32(%r15), %rdi
	movq	8(%rsp), %rsi
	call	memcmp@PLT
	testl	%eax, %eax
	jne	.L310
.L309:
	movq	%r14, %r8
	subq	%rbp, %r8
	cmpq	%r13, %r8
	jge	.L311
	cmpq	%r12, %r8
	jle	.L312
	movl	%r8d, %eax
.L310:
	testl	%eax, %eax
	js	.L312
.L311:
	movq	%r15, %rbx
	movq	16(%r15), %r15
	jmp	.L313
	.cfi_endproc
.LFE6114:
	.size	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE11equal_rangeERS7_, .-_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE11equal_rangeERS7_
	.section	.text._ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE24_M_get_insert_unique_posERS7_,"axG",@progbits,_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE24_M_get_insert_unique_posERS7_,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE24_M_get_insert_unique_posERS7_
	.type	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE24_M_get_insert_unique_posERS7_, @function
_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE24_M_get_insert_unique_posERS7_:
.LFB6286:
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
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$40, %rsp
	.cfi_def_cfa_offset 96
	movq	16(%rdi), %r15
	movq	%rdi, 24(%rsp)
	movq	%rsi, 16(%rsp)
	testq	%r15, %r15
	je	.L372
	movq	16(%rsp), %rax
	movl	$2147483648, %ebp
	movq	(%rax), %rdx
	movq	8(%rax), %r14
	movq	%rdx, 8(%rsp)
	jmp	.L353
	.p2align 4,,10
	.p2align 3
.L351:
	movq	16(%r15), %rax
	movl	$1, %esi
	testq	%rax, %rax
	je	.L373
.L358:
	movq	%rax, %r15
.L353:
	movq	40(%r15), %r12
	movq	32(%r15), %r13
	cmpq	%r12, %r14
	movq	%r12, %rbx
	cmovbe	%r14, %rbx
	testq	%rbx, %rbx
	je	.L348
	movq	8(%rsp), %rdi
	movq	%rbx, %rdx
	movq	%r13, %rsi
	call	memcmp@PLT
	testl	%eax, %eax
	jne	.L349
.L348:
	movq	%r14, %rax
	subq	%r12, %rax
	cmpq	%rbp, %rax
	jge	.L350
	movabsq	$-2147483649, %rcx
	cmpq	%rcx, %rax
	jle	.L351
.L349:
	testl	%eax, %eax
	js	.L351
.L350:
	movq	24(%r15), %rax
	xorl	%esi, %esi
	testq	%rax, %rax
	jne	.L358
.L373:
	movq	%r15, %rbp
	testb	%sil, %sil
	jne	.L347
.L354:
	testq	%rbx, %rbx
	je	.L356
	movq	8(%rsp), %rsi
	movq	%rbx, %rdx
	movq	%r13, %rdi
	call	memcmp@PLT
	testl	%eax, %eax
	je	.L356
.L357:
	xorl	%edx, %edx
	testl	%eax, %eax
	cmovns	%rdx, %rbp
	cmovs	%rdx, %r15
.L355:
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	movq	%r15, %rax
	popq	%rbx
	.cfi_def_cfa_offset 48
	movq	%rbp, %rdx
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
.L356:
	.cfi_restore_state
	movq	%r12, %rcx
	subq	%r14, %rcx
	cmpq	$2147483647, %rcx
	jg	.L361
	cmpq	$-2147483648, %rcx
	jl	.L362
	movl	%ecx, %eax
	jmp	.L357
	.p2align 4,,10
	.p2align 3
.L372:
	leaq	8(%rdi), %r15
.L347:
	movq	24(%rsp), %rax
	cmpq	%r15, 24(%rax)
	je	.L360
	movq	%r15, %rdi
	movq	%r15, %rbp
	call	_ZSt18_Rb_tree_decrementPSt18_Rb_tree_node_base@PLT
	movq	16(%rsp), %rdx
	movq	40(%rax), %r12
	movq	32(%rax), %r13
	movq	%rax, %r15
	movq	8(%rdx), %r14
	movq	(%rdx), %rcx
	movq	%r12, %rbx
	cmpq	%r12, %r14
	movq	%rcx, 8(%rsp)
	cmovbe	%r14, %rbx
	jmp	.L354
	.p2align 4,,10
	.p2align 3
.L360:
	movq	%r15, %rbp
	xorl	%r15d, %r15d
	jmp	.L355
	.p2align 4,,10
	.p2align 3
.L361:
	xorl	%ebp, %ebp
	jmp	.L355
.L362:
	xorl	%r15d, %r15d
	jmp	.L355
	.cfi_endproc
.LFE6286:
	.size	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE24_M_get_insert_unique_posERS7_, .-_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE24_M_get_insert_unique_posERS7_
	.section	.text._ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorIS8_ERS7_,"axG",@progbits,_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorIS8_ERS7_,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorIS8_ERS7_
	.type	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorIS8_ERS7_, @function
_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorIS8_ERS7_:
.LFB6092:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	leaq	8(%rdi), %rax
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
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$24, %rsp
	.cfi_def_cfa_offset 80
	cmpq	%rax, %rsi
	je	.L419
	movq	8(%rdx), %r13
	movq	40(%rsi), %r14
	movq	%rsi, %rbx
	movq	(%rdx), %r15
	movq	32(%rsi), %rcx
	cmpq	%r14, %r13
	movq	%r14, %rdx
	cmovbe	%r13, %rdx
	testq	%rdx, %rdx
	je	.L381
	movq	%rcx, %rsi
	movq	%r15, %rdi
	movq	%rdx, 8(%rsp)
	movq	%rcx, (%rsp)
	call	memcmp@PLT
	movq	(%rsp), %rcx
	movq	8(%rsp), %rdx
	testl	%eax, %eax
	jne	.L417
	movq	%r13, %rax
	subq	%r14, %rax
	cmpq	$2147483647, %rax
	jg	.L386
	cmpq	$-2147483648, %rax
	jl	.L384
	testl	%eax, %eax
.L417:
	js	.L384
.L386:
	movq	%r15, %rsi
	movq	%rcx, %rdi
	call	memcmp@PLT
	testl	%eax, %eax
	jne	.L392
.L385:
	movq	%r14, %rax
	subq	%r13, %rax
	cmpq	$2147483647, %rax
	jg	.L393
	cmpq	$-2147483648, %rax
	jl	.L394
.L392:
	testl	%eax, %eax
	js	.L394
.L393:
	movq	%rbx, %rax
	xorl	%edx, %edx
.L408:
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
.L381:
	.cfi_restore_state
	movq	%r13, %rax
	subq	%r14, %rax
	cmpq	$2147483647, %rax
	jg	.L385
	cmpq	$-2147483648, %rax
	jl	.L384
	testl	%eax, %eax
	jns	.L385
.L384:
	movq	%rbx, %rax
	movq	%rbx, %rdx
	cmpq	%rbx, 24(%rbp)
	je	.L408
	movq	%rbx, %rdi
	call	_ZSt18_Rb_tree_decrementPSt18_Rb_tree_node_base@PLT
	movq	%r13, %rdx
	movq	40(%rax), %r14
	movq	32(%rax), %rdi
	movq	%rax, %rcx
	cmpq	%r13, %r14
	cmovbe	%r14, %rdx
	testq	%rdx, %rdx
	je	.L388
	movq	%r15, %rsi
	movq	%rax, (%rsp)
	call	memcmp@PLT
	movq	(%rsp), %rcx
	testl	%eax, %eax
	jne	.L389
.L388:
	subq	%r13, %r14
	cmpq	$2147483647, %r14
	jg	.L376
	cmpq	$-2147483648, %r14
	jl	.L390
	movl	%r14d, %eax
.L389:
	testl	%eax, %eax
	jns	.L376
.L390:
	xorl	%eax, %eax
	cmpq	$0, 24(%rcx)
	cmovne	%rbx, %rax
	cmove	%rcx, %rbx
	movq	%rbx, %rdx
	jmp	.L408
	.p2align 4,,10
	.p2align 3
.L419:
	cmpq	$0, 40(%rdi)
	je	.L376
	movq	32(%rdi), %rbx
	movq	8(%rdx), %r14
	movq	(%rdx), %rsi
	movq	40(%rbx), %r13
	movq	%r14, %rdx
	movq	32(%rbx), %rdi
	cmpq	%r14, %r13
	cmovbe	%r13, %rdx
	testq	%rdx, %rdx
	je	.L377
	call	memcmp@PLT
	testl	%eax, %eax
	jne	.L378
.L377:
	subq	%r14, %r13
	cmpq	$2147483647, %r13
	jg	.L376
	cmpq	$-2147483648, %r13
	jl	.L418
	movl	%r13d, %eax
.L378:
	testl	%eax, %eax
	jns	.L376
.L418:
	addq	$24, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	movq	%rbx, %rdx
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
.L394:
	.cfi_restore_state
	cmpq	%rbx, 32(%rbp)
	je	.L418
	movq	%rbx, %rdi
	call	_ZSt18_Rb_tree_incrementPSt18_Rb_tree_node_base@PLT
	movq	%r13, %rdx
	movq	40(%rax), %rcx
	movq	32(%rax), %rsi
	movq	%rax, %r14
	cmpq	%r13, %rcx
	cmovbe	%rcx, %rdx
	testq	%rdx, %rdx
	je	.L396
	movq	%r15, %rdi
	movq	%rcx, (%rsp)
	call	memcmp@PLT
	movq	(%rsp), %rcx
	testl	%eax, %eax
	jne	.L397
.L396:
	movq	%r13, %rax
	subq	%rcx, %rax
	cmpq	$2147483647, %rax
	jg	.L376
	cmpq	$-2147483648, %rax
	jl	.L398
.L397:
	testl	%eax, %eax
	js	.L398
.L376:
	addq	$24, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	movq	%r12, %rsi
	movq	%rbp, %rdi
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
	jmp	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE24_M_get_insert_unique_posERS7_
	.p2align 4,,10
	.p2align 3
.L398:
	.cfi_restore_state
	xorl	%eax, %eax
	cmpq	$0, 24(%rbx)
	cmovne	%r14, %rbx
	cmovne	%r14, %rax
	movq	%rbx, %rdx
	jmp	.L408
	.cfi_endproc
.LFE6092:
	.size	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorIS8_ERS7_, .-_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorIS8_ERS7_
	.section	.text._ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE19_M_find_before_nodeEmRS7_m,"axG",@progbits,_ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE19_M_find_before_nodeEmRS7_m,comdat
	.align 2
	.p2align 4
	.weak	_ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE19_M_find_before_nodeEmRS7_m
	.type	_ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE19_M_find_before_nodeEmRS7_m, @function
_ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE19_M_find_before_nodeEmRS7_m:
.LFB6335:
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
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$8, %rsp
	.cfi_def_cfa_offset 64
	movq	(%rdi), %rax
	movq	(%rax,%rsi,8), %r12
	testq	%r12, %r12
	je	.L420
	movq	(%r12), %rbx
	movq	%rcx, %r14
	movq	%rdi, %rbp
	movq	%rsi, %r13
	movq	%rdx, %r15
	movq	48(%rbx), %rcx
	jmp	.L423
	.p2align 4,,10
	.p2align 3
.L422:
	movq	(%rbx), %rsi
	testq	%rsi, %rsi
	je	.L424
	movq	48(%rsi), %rcx
	xorl	%edx, %edx
	movq	%rbx, %r12
	movq	%rcx, %rax
	divq	8(%rbp)
	cmpq	%rdx, %r13
	jne	.L424
	movq	%rsi, %rbx
.L423:
	cmpq	%r14, %rcx
	jne	.L422
	movq	8(%r15), %rdx
	cmpq	16(%rbx), %rdx
	jne	.L422
	testq	%rdx, %rdx
	je	.L420
	movq	8(%rbx), %rsi
	movq	(%r15), %rdi
	call	memcmp@PLT
	testl	%eax, %eax
	jne	.L422
.L420:
	addq	$8, %rsp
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
	.p2align 4,,10
	.p2align 3
.L424:
	.cfi_restore_state
	xorl	%r12d, %r12d
	jmp	.L420
	.cfi_endproc
.LFE6335:
	.size	_ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE19_M_find_before_nodeEmRS7_m, .-_ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE19_M_find_before_nodeEmRS7_m
	.section	.rodata._ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EE2atERS8_.str1.1,"aMS",@progbits,1
.LC2:
	.string	"unordered_map::at"
	.section	.text._ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EE2atERS8_,"axG",@progbits,_ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EE2atERS8_,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EE2atERS8_
	.type	_ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EE2atERS8_, @function
_ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EE2atERS8_:
.LFB5901:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA5901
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
	cmpq	$20, 24(%rdi)
	movq	%rdi, %rbx
	ja	.L437
	movq	16(%rdi), %rbx
	testq	%rbx, %rbx
	je	.L438
	movq	8(%rsi), %rbp
	jmp	.L441
	.p2align 4,,10
	.p2align 3
.L439:
	movq	(%rbx), %rbx
	testq	%rbx, %rbx
	je	.L438
.L441:
	cmpq	16(%rbx), %rbp
	jne	.L439
	movq	8(%rbx), %rsi
	movq	(%r12), %rdi
	testq	%rbp, %rbp
	je	.L440
	movq	%rbp, %rdx
	call	memcmp@PLT
	testl	%eax, %eax
	jne	.L439
.L440:
	leaq	40(%rbx), %rax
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
.L437:
	.cfi_restore_state
	movq	8(%rsi), %rsi
	movq	(%r12), %rdi
	movl	$3339675911, %edx
	call	_ZSt11_Hash_bytesPKvmm@PLT
	xorl	%edx, %edx
	movq	%rbx, %rdi
	movq	%rax, %rcx
	divq	8(%rbx)
	movq	%rdx, %rsi
	movq	%r12, %rdx
	call	_ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE19_M_find_before_nodeEmRS7_m
	testq	%rax, %rax
	je	.L438
	movq	(%rax), %rbx
	testq	%rbx, %rbx
	jne	.L440
.L438:
	leaq	.LC2(%rip), %rdi
.LEHB7:
	call	_ZSt20__throw_out_of_rangePKc@PLT
.LEHE7:
	.cfi_endproc
.LFE5901:
	.section	.gcc_except_table._ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EE2atERS8_,"aG",@progbits,_ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EE2atERS8_,comdat
.LLSDA5901:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE5901-.LLSDACSB5901
.LLSDACSB5901:
	.uleb128 .LEHB7-.LFB5901
	.uleb128 .LEHE7-.LEHB7
	.uleb128 0
	.uleb128 0
.LLSDACSE5901:
	.section	.text._ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EE2atERS8_,"axG",@progbits,_ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EE2atERS8_,comdat
	.size	_ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EE2atERS8_, .-_ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EE2atERS8_
	.section	.text._ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE4findERS7_,"axG",@progbits,_ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE4findERS7_,comdat
	.align 2
	.p2align 4
	.weak	_ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE4findERS7_
	.type	_ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE4findERS7_, @function
_ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE4findERS7_:
.LFB6173:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA6173
	endbr64
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	movq	%rdi, %rbx
	subq	$8, %rsp
	.cfi_def_cfa_offset 48
	cmpq	$20, 24(%rdi)
	ja	.L460
	movq	16(%rdi), %rbx
	testq	%rbx, %rbx
	je	.L461
	movq	8(%rsi), %rbp
	jmp	.L464
	.p2align 4,,10
	.p2align 3
.L462:
	movq	(%rbx), %rbx
	testq	%rbx, %rbx
	je	.L461
.L464:
	cmpq	16(%rbx), %rbp
	jne	.L462
	testq	%rbp, %rbp
	je	.L461
	movq	(%r12), %r13
.L463:
	movq	8(%rbx), %rsi
	movq	%rbp, %rdx
	movq	%r13, %rdi
	call	memcmp@PLT
	testl	%eax, %eax
	je	.L461
	movq	(%rbx), %rbx
	testq	%rbx, %rbx
	je	.L461
	cmpq	%rbp, 16(%rbx)
	je	.L463
	movq	(%rbx), %rbx
	testq	%rbx, %rbx
	jne	.L464
.L461:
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
.L460:
	.cfi_restore_state
	movq	8(%rsi), %rsi
	movq	(%r12), %rdi
	movl	$3339675911, %edx
	call	_ZSt11_Hash_bytesPKvmm@PLT
	xorl	%edx, %edx
	movq	%rbx, %rdi
	movq	%rax, %rcx
	divq	8(%rbx)
	movq	%rdx, %rsi
	movq	%r12, %rdx
	call	_ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE19_M_find_before_nodeEmRS7_m
	movq	%rax, %rbx
	testq	%rax, %rax
	je	.L461
	movq	(%rax), %rbx
	addq	$8, %rsp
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
	.cfi_endproc
.LFE6173:
	.section	.gcc_except_table._ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE4findERS7_,"aG",@progbits,_ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE4findERS7_,comdat
.LLSDA6173:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE6173-.LLSDACSB6173
.LLSDACSB6173:
.LLSDACSE6173:
	.section	.text._ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE4findERS7_,"axG",@progbits,_ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE4findERS7_,comdat
	.size	_ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE4findERS7_, .-_ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE4findERS7_
	.section	.text._ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE9_M_rehashEmRKm,"axG",@progbits,_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE9_M_rehashEmRKm,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE9_M_rehashEmRKm
	.type	_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE9_M_rehashEmRKm, @function
_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE9_M_rehashEmRKm:
.LFB6340:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA6340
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
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	movq	%rsi, %rbx
	subq	$8, %rsp
	.cfi_def_cfa_offset 48
	cmpq	$1, %rsi
	je	.L505
	movq	%rsi, %rax
	movq	%rdx, %r12
	shrq	$60, %rax
	jne	.L506
	leaq	0(,%rsi,8), %r13
	movq	%r13, %rdi
.LEHB8:
	call	_Znwm@PLT
	movq	%r13, %rdx
	xorl	%esi, %esi
	movq	%rax, %rdi
	movq	%rax, %r12
	call	memset@PLT
	leaq	48(%rbp), %r10
.L486:
	movq	16(%rbp), %rsi
	movq	$0, 16(%rbp)
	testq	%rsi, %rsi
	je	.L489
	xorl	%r8d, %r8d
	leaq	16(%rbp), %r9
	jmp	.L493
	.p2align 4,,10
	.p2align 3
.L490:
	movq	(%rdi), %rdx
	movq	%rdx, (%rcx)
	movq	(%rax), %rax
	movq	%rcx, (%rax)
	testq	%rsi, %rsi
	je	.L489
.L493:
	movq	%rsi, %rcx
	xorl	%edx, %edx
	movq	(%rsi), %rsi
	movq	48(%rcx), %rax
	divq	%rbx
	leaq	(%r12,%rdx,8), %rax
	movq	(%rax), %rdi
	testq	%rdi, %rdi
	jne	.L490
	movq	16(%rbp), %rdi
	movq	%rdi, (%rcx)
	movq	%rcx, 16(%rbp)
	movq	%r9, (%rax)
	cmpq	$0, (%rcx)
	je	.L491
	movq	%rcx, (%r12,%r8,8)
.L491:
	movq	%rdx, %r8
	testq	%rsi, %rsi
	jne	.L493
.L489:
	movq	0(%rbp), %rdi
	movq	8(%rbp), %rsi
	cmpq	%r10, %rdi
	je	.L494
	salq	$3, %rsi
	call	_ZdlPvm@PLT
.L494:
	movq	%rbx, 8(%rbp)
	movq	%r12, 0(%rbp)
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
.L505:
	.cfi_restore_state
	leaq	48(%rdi), %r10
	movq	$0, 48(%rdi)
	movq	%r10, %r12
	jmp	.L486
	.p2align 4,,10
	.p2align 3
.L506:
	shrq	$61, %rbx
	je	.L488
	call	_ZSt28__throw_bad_array_new_lengthv@PLT
.L488:
	call	_ZSt17__throw_bad_allocv@PLT
.LEHE8:
.L497:
	endbr64
	movq	%rax, %rdi
.L495:
	call	__cxa_begin_catch@PLT
	movq	(%r12), %rax
	movq	%rax, 40(%rbp)
.LEHB9:
	call	__cxa_rethrow@PLT
.LEHE9:
.L498:
	endbr64
	movq	%rax, %rbx
.L496:
	call	__cxa_end_catch@PLT
	movq	%rbx, %rdi
.LEHB10:
	call	_Unwind_Resume@PLT
.LEHE10:
	.cfi_endproc
.LFE6340:
	.section	.gcc_except_table._ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE9_M_rehashEmRKm,"aG",@progbits,_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE9_M_rehashEmRKm,comdat
	.align 4
.LLSDA6340:
	.byte	0xff
	.byte	0x9b
	.uleb128 .LLSDATT6340-.LLSDATTD6340
.LLSDATTD6340:
	.byte	0x1
	.uleb128 .LLSDACSE6340-.LLSDACSB6340
.LLSDACSB6340:
	.uleb128 .LEHB8-.LFB6340
	.uleb128 .LEHE8-.LEHB8
	.uleb128 .L497-.LFB6340
	.uleb128 0x1
	.uleb128 .LEHB9-.LFB6340
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L498-.LFB6340
	.uleb128 0
	.uleb128 .LEHB10-.LFB6340
	.uleb128 .LEHE10-.LEHB10
	.uleb128 0
	.uleb128 0
.LLSDACSE6340:
	.byte	0x1
	.byte	0
	.align 4
	.long	0

.LLSDATT6340:
	.section	.text._ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE9_M_rehashEmRKm,"axG",@progbits,_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE9_M_rehashEmRKm,comdat
	.size	_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE9_M_rehashEmRKm, .-_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE9_M_rehashEmRKm
	.section	.text._ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EEixEOS6_,"axG",@progbits,_ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EEixEOS6_,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EEixEOS6_
	.type	_ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EEixEOS6_, @function
_ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EEixEOS6_:
.LFB5896:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA5896
	endbr64
	pushq	%r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	movl	$3339675911, %edx
	pushq	%r13
	.cfi_def_cfa_offset 24
	.cfi_offset 13, -24
	pushq	%r12
	.cfi_def_cfa_offset 32
	.cfi_offset 12, -32
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 40
	.cfi_offset 6, -40
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -48
	subq	$16, %rsp
	.cfi_def_cfa_offset 64
	movq	8(%rsi), %rsi
	movq	(%r12), %rdi
	movq	%fs:40, %rax
	movq	%rax, 8(%rsp)
	xorl	%eax, %eax
	call	_ZSt11_Hash_bytesPKvmm@PLT
	xorl	%edx, %edx
	movq	%rbp, %rdi
	movq	%rax, %r13
	divq	8(%rbp)
	movq	%r13, %rcx
	movq	%rdx, %r14
	movq	%r12, %rdx
	movq	%r14, %rsi
	call	_ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE19_M_find_before_nodeEmRS7_m
	testq	%rax, %rax
	je	.L508
	movq	(%rax), %rbx
	testq	%rbx, %rbx
	je	.L509
.L540:
	leaq	40(%rbx), %rax
	movq	8(%rsp), %rdx
	subq	%fs:40, %rdx
	jne	.L541
	addq	$16, %rsp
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
	.p2align 4,,10
	.p2align 3
.L508:
	.cfi_restore_state
	movl	$56, %edi
.LEHB11:
	call	_Znwm@PLT
.LEHE11:
	movq	(%r12), %rdx
	leaq	24(%rax), %rcx
	movq	$0, (%rax)
	movq	%rax, %rbx
	movq	%rcx, 8(%rax)
	leaq	16(%r12), %rax
	cmpq	%rdx, %rax
	je	.L526
.L511:
	movq	%rdx, 8(%rbx)
	movq	16(%r12), %rdx
	movq	%rdx, 24(%rbx)
	movq	8(%r12), %rdx
.L513:
	movb	$0, 16(%r12)
	leaq	32(%rbp), %rdi
	movl	$1, %ecx
	movq	$0, 8(%r12)
	movq	8(%rbp), %rsi
	movq	%rdx, 16(%rbx)
	movq	24(%rbp), %rdx
	movq	%rax, (%r12)
	movq	40(%rbp), %rax
	movl	$0, 40(%rbx)
	movq	%rax, (%rsp)
.LEHB12:
	call	_ZNKSt8__detail20_Prime_rehash_policy14_M_need_rehashEmmm@PLT
.LEHE12:
	movq	%rdx, %rsi
	testb	%al, %al
	jne	.L542
.L520:
	movq	0(%rbp), %rsi
	movq	%r13, 48(%rbx)
	leaq	(%rsi,%r14,8), %rcx
	movq	(%rcx), %rax
	testq	%rax, %rax
	je	.L521
	movq	(%rax), %rax
	movq	%rax, (%rbx)
	movq	(%rcx), %rax
	movq	%rbx, (%rax)
.L522:
	addq	$1, 24(%rbp)
	jmp	.L540
	.p2align 4,,10
	.p2align 3
.L509:
	movl	$56, %edi
.LEHB13:
	call	_Znwm@PLT
.LEHE13:
	movq	(%r12), %rdx
	leaq	24(%rax), %rcx
	movq	$0, (%rax)
	movq	%rax, %rbx
	movq	%rcx, 8(%rax)
	leaq	16(%r12), %rax
	cmpq	%rax, %rdx
	jne	.L511
.L526:
	movq	8(%r12), %rdx
	leaq	1(%rdx), %rsi
	cmpl	$8, %esi
	jnb	.L514
	testb	$4, %sil
	jne	.L543
	testl	%esi, %esi
	je	.L513
	movzbl	(%rax), %edx
	movb	%dl, (%rcx)
	testb	$2, %sil
	jne	.L536
.L539:
	movq	8(%r12), %rdx
	jmp	.L513
	.p2align 4,,10
	.p2align 3
.L542:
	movq	%rsp, %rdx
	movq	%rbp, %rdi
.LEHB14:
	call	_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE9_M_rehashEmRKm
.LEHE14:
	movq	%r13, %rax
	xorl	%edx, %edx
	divq	8(%rbp)
	movq	%rdx, %r14
	jmp	.L520
	.p2align 4,,10
	.p2align 3
.L521:
	movq	16(%rbp), %rax
	movq	%rbx, 16(%rbp)
	movq	%rax, (%rbx)
	testq	%rax, %rax
	je	.L523
	movq	48(%rax), %rax
	xorl	%edx, %edx
	divq	8(%rbp)
	movq	%rbx, (%rsi,%rdx,8)
.L523:
	leaq	16(%rbp), %rax
	movq	%rax, (%rcx)
	jmp	.L522
	.p2align 4,,10
	.p2align 3
.L514:
	movq	(%rax), %rdx
	leaq	8(%rcx), %r9
	movq	%rax, %r8
	andq	$-8, %r9
	movq	%rdx, (%rcx)
	movl	%esi, %edx
	movq	-8(%rax,%rdx), %rdi
	movq	%rdi, -8(%rcx,%rdx)
	subq	%r9, %rcx
	leal	(%rsi,%rcx), %edx
	subq	%rcx, %r8
	andl	$-8, %edx
	cmpl	$8, %edx
	jb	.L539
	andl	$-8, %edx
	xorl	%ecx, %ecx
.L518:
	movl	%ecx, %esi
	addl	$8, %ecx
	movq	(%r8,%rsi), %rdi
	movq	%rdi, (%r9,%rsi)
	cmpl	%edx, %ecx
	jb	.L518
	jmp	.L539
.L543:
	movl	(%rax), %edx
	movl	%edx, (%rcx)
	movl	%esi, %edx
	movl	-4(%rax,%rdx), %esi
	movl	%esi, -4(%rcx,%rdx)
	movq	8(%r12), %rdx
	jmp	.L513
.L536:
	movl	%esi, %edx
	movzwl	-2(%rax,%rdx), %esi
	movw	%si, -2(%rcx,%rdx)
	movq	8(%r12), %rdx
	jmp	.L513
.L524:
	leaq	8(%rbx), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movl	$56, %esi
	movq	%rbx, %rdi
	call	_ZdlPvm@PLT
	movq	8(%rsp), %rax
	subq	%fs:40, %rax
	je	.L525
.L541:
	call	__stack_chk_fail@PLT
.L528:
	endbr64
	movq	%rax, %rbp
	jmp	.L524
.L525:
	movq	%rbp, %rdi
.LEHB15:
	call	_Unwind_Resume@PLT
.LEHE15:
	.cfi_endproc
.LFE5896:
	.section	.gcc_except_table._ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EEixEOS6_,"aG",@progbits,_ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EEixEOS6_,comdat
.LLSDA5896:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE5896-.LLSDACSB5896
.LLSDACSB5896:
	.uleb128 .LEHB11-.LFB5896
	.uleb128 .LEHE11-.LEHB11
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB12-.LFB5896
	.uleb128 .LEHE12-.LEHB12
	.uleb128 .L528-.LFB5896
	.uleb128 0
	.uleb128 .LEHB13-.LFB5896
	.uleb128 .LEHE13-.LEHB13
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB14-.LFB5896
	.uleb128 .LEHE14-.LEHB14
	.uleb128 .L528-.LFB5896
	.uleb128 0
	.uleb128 .LEHB15-.LFB5896
	.uleb128 .LEHE15-.LEHB15
	.uleb128 0
	.uleb128 0
.LLSDACSE5896:
	.section	.text._ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EEixEOS6_,"axG",@progbits,_ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EEixEOS6_,comdat
	.size	_ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EEixEOS6_, .-_ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EEixEOS6_
	.section	.rodata.str1.1
.LC3:
	.string	"hello "
.LC11:
	.string	"cs"
.LC12:
	.string	"str"
.LC13:
	.string	"the"
.LC14:
	.string	"cat"
.LC15:
	.string	"dog"
.LC18:
	.string	"k"
.LC19:
	.string	"k7"
.LC20:
	.string	"x"
.LC23:
	.string	" word"
.LC24:
	.string	"10 0x1f abc 7,8\nline two\n\nend"
.LC25:
	.string	"zz"
.LC26:
	.string	"hello world"
.LC27:
	.string	"HELLO!!"
.LC28:
	.string	"--"
.LC29:
	.string	"basic_string::append"
.LC30:
	.string	"basic_string::erase"
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC31:
	.string	"%s: __pos (which is %zu) > this->size() (which is %zu)"
	.section	.rodata.str1.1
.LC32:
	.string	"wor"
.LC33:
	.string	"z"
.LC34:
	.string	"a"
.LC35:
	.string	"42"
.LC36:
	.string	"stoi"
.LC37:
	.string	"1.5"
.LC38:
	.string	"stod"
.LC40:
	.string	"%f"
.LC42:
	.string	"ab"
.LC43:
	.string	"cd"
	.section	.rodata.str1.8
	.align 8
.LC44:
	.string	"basic_string::at: __n (which is %zu) >= this->size() (which is %zu)"
	.section	.rodata.str1.1
.LC45:
	.string	"sum "
.LC50:
	.string	"abc\n"
	.section	.text.unlikely,"ax",@progbits
.LCOLDB65:
	.section	.text.startup,"ax",@progbits
.LHOTB65:
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB5129:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA5129
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	leaq	.LC3(%rip), %rsi
	leaq	_ZSt4cout(%rip), %rdi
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
	subq	$2296, %rsp
	.cfi_def_cfa_offset 2352
	movq	%fs:40, %rax
	movq	%rax, 2280(%rsp)
	xorl	%eax, %eax
.LEHB16:
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
	movl	$42, %esi
	movq	%rax, %rdi
	call	_ZNSolsEi@PLT
	movl	$32, %esi
	movq	%rax, %rdi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movsd	.LC4(%rip), %xmm0
	movq	%rax, %rdi
	call	_ZNSo9_M_insertIdEERSoT_@PLT
	movl	$32, %esi
	movq	%rax, %rdi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movl	$1, %esi
	movq	%rax, %rdi
	call	_ZNSo9_M_insertIbEERSoT_@PLT
	xorl	%esi, %esi
	movq	%rax, %rdi
	movq	(%rax), %rax
	movq	-24(%rax), %rcx
	addq	%rdi, %rcx
	orl	$1, 24(%rcx)
	call	_ZNSo9_M_insertIbEERSoT_@PLT
	movl	$10, %esi
	movq	%rax, %rbx
	movq	(%rax), %rax
	movq	-24(%rax), %rax
	movq	240(%rbx,%rax), %rdi
	call	_ZNKSt9basic_iosIcSt11char_traitsIcEE5widenEc.isra.0
	movq	%rbx, %rdi
	movsbl	%al, %esi
	call	_ZNSo3putEc@PLT
	movq	%rax, %rdi
	call	_ZNSo5flushEv@PLT
	movq	_ZSt4cout(%rip), %rax
	leaq	_ZSt4cout(%rip), %rdx
	movl	$255, %esi
	leaq	_ZSt4cout(%rip), %rdi
	addq	-24(%rax), %rdx
	movl	24(%rdx), %eax
	andl	$-75, %eax
	orl	$8, %eax
	movl	%eax, 24(%rdx)
	call	_ZNSolsEi@PLT
	movl	$32, %esi
	movq	%rax, %rdi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movl	$255, %esi
	movq	%rax, %rdi
	movq	(%rax), %rax
	movq	-24(%rax), %rcx
	addq	%rdi, %rcx
	orl	$512, 24(%rcx)
	call	_ZNSolsEi@PLT
	movl	$32, %esi
	movq	%rax, %rdi
	movq	(%rax), %rax
	movq	-24(%rax), %rdx
	addq	%rdi, %rdx
	movl	24(%rdx), %eax
	andl	$-75, %eax
	orl	$64, %eax
	movl	%eax, 24(%rdx)
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movl	$8, %esi
	movq	%rax, %rdi
	call	_ZNSolsEi@PLT
	movl	$32, %esi
	movq	%rax, %rdi
	movq	(%rax), %rax
	movq	-24(%rax), %rdx
	addq	%rdi, %rdx
	movl	24(%rdx), %eax
	andl	$-75, %eax
	orl	$2, %eax
	movl	%eax, 24(%rdx)
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movl	$48879, %esi
	movq	%rax, %rdi
	movq	(%rax), %rax
	movq	-24(%rax), %rdx
	addq	%rdi, %rdx
	movl	24(%rdx), %eax
	andl	$-75, %eax
	orl	$16392, %eax
	movl	%eax, 24(%rdx)
	call	_ZNSolsEi@PLT
	movl	$10, %esi
	movq	%rax, %rdi
	movq	(%rax), %rax
	movq	-24(%rax), %rdx
	addq	%rdi, %rdx
	movl	24(%rdx), %eax
	andl	$-16971, %eax
	orl	$2, %eax
	movl	%eax, 24(%rdx)
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movq	_ZSt4cout(%rip), %rax
	movl	$42, %esi
	leaq	_ZSt4cout(%rip), %rcx
	movq	%rcx, %rdi
	movq	-24(%rax), %rax
	movq	$8, 16(%rcx,%rax)
	call	_ZNSolsEi@PLT
	movl	$124, %esi
	movq	%rax, %rdi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movl	$42, %esi
	movq	%rax, %rdi
	movq	(%rax), %rax
	movq	-24(%rax), %rdx
	addq	%rdi, %rdx
	movl	24(%rdx), %eax
	movq	$8, 16(%rdx)
	andb	$79, %al
	orl	$32, %eax
	movl	%eax, 24(%rdx)
	call	_ZNSolsEi@PLT
	movl	$124, %esi
	movq	%rax, %rdi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movq	%rax, %rbx
	movq	(%rax), %rax
	movq	-24(%rax), %rbp
	addq	%rbx, %rbp
	cmpb	$0, 225(%rbp)
	movq	%rbp, %rdx
	je	.L794
.L545:
	movb	$42, 224(%rbp)
	movl	24(%rdx), %eax
	movq	%rbx, %rdi
	movl	$-42, %esi
	movq	$8, 16(%rdx)
	andb	$79, %al
	orb	$-128, %al
	movl	%eax, 24(%rdx)
	call	_ZNSolsEi@PLT
	movl	$124, %esi
	movq	%rax, %rdi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movl	$-42, %esi
	movq	%rax, %rdi
	movq	(%rax), %rax
	movq	-24(%rax), %rdx
	addq	%rdi, %rdx
	movl	24(%rdx), %eax
	movq	$8, 16(%rdx)
	andb	$79, %al
	orl	$16, %eax
	movl	%eax, 24(%rdx)
	call	_ZNSolsEi@PLT
	movq	%rax, %rbx
	movq	(%rax), %rax
	movq	-24(%rax), %rbp
	addq	%rbx, %rbp
	cmpb	$0, 225(%rbp)
	je	.L795
.L546:
	movb	$32, 224(%rbp)
	movl	$10, %esi
	movq	%rbx, %rdi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movq	_ZSt4cout(%rip), %rax
	leaq	_ZSt4cout(%rip), %rdx
	movsd	.LC5(%rip), %xmm0
	leaq	_ZSt4cout(%rip), %rdi
	addq	-24(%rax), %rdx
	movl	24(%rdx), %eax
	movq	$3, 8(%rdx)
	andl	$-261, %eax
	orl	$4, %eax
	movl	%eax, 24(%rdx)
	call	_ZNSo9_M_insertIdEERSoT_@PLT
	movl	$32, %esi
	movq	%rax, %rdi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movsd	.LC6(%rip), %xmm0
	movq	%rax, %rdi
	movq	(%rax), %rax
	movq	-24(%rax), %rdx
	addq	%rdi, %rdx
	movl	24(%rdx), %eax
	andl	$-261, %eax
	orb	$1, %ah
	movl	%eax, 24(%rdx)
	call	_ZNSo9_M_insertIdEERSoT_@PLT
	movl	$32, %esi
	movq	%rax, %rdi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movsd	.LC7(%rip), %xmm0
	movq	%rax, %rdi
	movq	(%rax), %rax
	movq	-24(%rax), %rcx
	addq	%rdi, %rcx
	andl	$-261, 24(%rcx)
	call	_ZNSo9_M_insertIdEERSoT_@PLT
	movl	$32, %esi
	movq	%rax, %rdi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movsd	.LC8(%rip), %xmm0
	movq	%rax, %rdi
	call	_ZNSo9_M_insertIdEERSoT_@PLT
	movl	$32, %esi
	movq	%rax, %rdi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	pushq	$16381
	.cfi_def_cfa_offset 2360
	movabsq	$-6148914691236517205, %r8
	pushq	%r8
	.cfi_def_cfa_offset 2368
	movq	%rax, %rdi
	call	_ZNSo9_M_insertIeEERSoT_@PLT
	popq	%r9
	.cfi_def_cfa_offset 2360
	movl	$32, %esi
	popq	%r10
	.cfi_def_cfa_offset 2352
	movq	%rax, %rdi
	leaq	1664(%rsp), %r15
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movl	$5, %esi
	movq	%rax, %rdi
	movq	(%rax), %rax
	movq	-24(%rax), %rcx
	addq	%rdi, %rcx
	orl	$2048, 24(%rcx)
	call	_ZNSolsEi@PLT
	movl	$10, %esi
	movq	%rax, %rdi
	movq	(%rax), %rax
	movq	-24(%rax), %rcx
	addq	%rdi, %rcx
	andl	$-2049, 24(%rcx)
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movq	.LC10(%rip), %rax
	leaq	_ZSt4cout(%rip), %rdi
	movq	%rax, 288(%rsp)
	leaq	288(%rsp), %rax
	movq	%rax, %rsi
	movq	%rax, 8(%rsp)
	call	_ZlsRSoRK1P
	movl	$32, %esi
	movq	%rax, %rdi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movl	$4660, %esi
	movq	%rax, %rdi
	call	_ZNSo9_M_insertIPKvEERSoT_@PLT
	movl	$32, %esi
	movq	%rax, %rdi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	leaq	.LC11(%rip), %rsi
	movq	%rax, %rdi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
	movl	$32, %esi
	movq	%rax, %rdi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	leaq	.LC12(%rip), %rsi
	movq	%r15, %rdi
	movq	%rax, %rbx
	leaq	240(%rsp), %rax
	movq	%rax, %rdx
	movq	%rax, 80(%rsp)
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_
.LEHE16:
	movq	1672(%rsp), %rdx
	movq	1664(%rsp), %rsi
	movq	%rbx, %rdi
.LEHB17:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	movq	%rax, %rdi
	movl	$32, %esi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movq	%rax, %rdi
	movl	$-3, %esi
	call	_ZNSolsEs@PLT
	movq	%rax, %rdi
	movl	$32, %esi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movq	%rax, %rdi
	movl	$117, %esi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movq	%rax, %rdi
	movl	$32, %esi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movabsq	$123456789012345, %rsi
	movq	%rax, %rdi
	call	_ZNSo9_M_insertIxEERSoT_@PLT
	movq	%rax, %rdi
	movl	$32, %esi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movq	%rax, %rdi
	movq	$-1, %rsi
	call	_ZNSo9_M_insertIyEERSoT_@PLT
	movq	%rax, %rdi
	leaq	.LC13(%rip), %rax
	movl	$10, %esi
	movq	%rax, %xmm0
	leaq	.LC15(%rip), %rax
	movdqa	%xmm0, %xmm6
	movdqa	%xmm0, %xmm7
	movq	%rax, %xmm1
	movhps	.LC64(%rip), %xmm6
	punpcklqdq	%xmm1, %xmm7
	movaps	%xmm6, 32(%rsp)
	movaps	%xmm7, 16(%rsp)
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
.LEHE17:
	movq	%r15, %rdi
	leaq	1280(%rsp), %r13
	leaq	1680(%rsp), %r12
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	leaq	200(%rsp), %rax
	movdqa	16(%rsp), %xmm7
	movq	%r13, 16(%rsp)
	movq	%rax, 48(%rsp)
	movdqa	32(%rsp), %xmm6
	movq	%rax, 216(%rsp)
	movq	%rax, 224(%rsp)
	leaq	1312(%rsp), %rax
	movq	%rax, 64(%rsp)
	leaq	192(%rsp), %rax
	movl	$0, 200(%rsp)
	movq	$0, 208(%rsp)
	movq	$0, 232(%rsp)
	movq	%rax, 72(%rsp)
	movaps	%xmm6, 1280(%rsp)
	movaps	%xmm7, 1296(%rsp)
.L573:
	movq	16(%rsp), %rax
	movq	%r12, 1664(%rsp)
	movq	(%rax), %rbp
	testq	%rbp, %rbp
	je	.L796
	movq	%rbp, %rdi
	call	strlen@PLT
	movq	%rax, 288(%rsp)
	movq	%rax, %rbx
	cmpq	$15, %rax
	ja	.L797
	cmpq	$1, %rax
	jne	.L551
	movzbl	0(%rbp), %edx
	movb	%dl, 1680(%rsp)
.L553:
	movq	%r12, %rdx
.L552:
	movq	%rax, 1672(%rsp)
	movb	$0, (%rdx,%rax)
	movq	208(%rsp), %rbp
	testq	%rbp, %rbp
	je	.L689
	movq	1664(%rsp), %r8
	movq	48(%rsp), %r14
	movq	%r12, 32(%rsp)
	movq	1672(%rsp), %rcx
	movq	%r13, 56(%rsp)
	movq	%rbp, %r13
	movq	%r8, %rbp
	movq	%rcx, %r12
	jmp	.L560
	.p2align 4,,10
	.p2align 3
.L558:
	movq	24(%r13), %r13
	testq	%r13, %r13
	je	.L798
.L560:
	movq	40(%r13), %rbx
	movq	%r12, %rdx
	movq	32(%r13), %rdi
	cmpq	%r12, %rbx
	cmovbe	%rbx, %rdx
	testq	%rdx, %rdx
	je	.L555
	movq	%rbp, %rsi
	call	memcmp@PLT
	testl	%eax, %eax
	jne	.L556
.L555:
	subq	%r12, %rbx
	movl	$2147483648, %eax
	cmpq	%rax, %rbx
	jge	.L557
	movabsq	$-2147483649, %rax
	cmpq	%rax, %rbx
	jle	.L558
	movl	%ebx, %eax
.L556:
	testl	%eax, %eax
	js	.L558
.L557:
	movq	%r13, %r14
	movq	16(%r13), %r13
	testq	%r13, %r13
	jne	.L560
.L798:
	movq	48(%rsp), %rax
	movq	%r12, %rcx
	movq	56(%rsp), %r13
	movq	%rbp, %r8
	movq	32(%rsp), %r12
	cmpq	%rax, %r14
	je	.L554
	movq	40(%r14), %rbx
	movq	%rcx, %rdx
	movq	32(%r14), %rsi
	cmpq	%rcx, %rbx
	cmovbe	%rbx, %rdx
	testq	%rdx, %rdx
	je	.L561
	movq	%rbp, %rdi
	movq	%rcx, 56(%rsp)
	movq	%rbp, 32(%rsp)
	call	memcmp@PLT
	movq	56(%rsp), %rcx
	movq	%rbp, %r8
	testl	%eax, %eax
	jne	.L562
.L561:
	subq	%rbx, %rcx
	movl	$2147483648, %eax
	cmpq	%rax, %rcx
	jge	.L563
	movabsq	$-2147483649, %rax
	cmpq	%rax, %rcx
	jle	.L554
	movl	%ecx, %eax
.L562:
	testl	%eax, %eax
	jns	.L563
.L554:
	movl	$72, %edi
	movq	%r14, %rbx
.LEHB18:
	call	_Znwm@PLT
.LEHE18:
	leaq	48(%rax), %r10
	movq	%rax, %r14
	movq	1672(%rsp), %r9
	movq	%r10, 32(%rax)
	movq	1664(%rsp), %rax
	cmpq	%r12, %rax
	je	.L799
	movq	%rax, 32(%r14)
	movq	1680(%rsp), %rax
	movq	%rax, 48(%r14)
.L565:
	movq	%r9, 40(%r14)
	movq	72(%rsp), %rdi
	movq	%rbx, %rsi
	leaq	32(%r14), %rdx
	movl	$0, 64(%r14)
	movq	%r10, 32(%rsp)
	movq	%r9, 56(%rsp)
	movq	%r12, 1664(%rsp)
	movq	$0, 1672(%rsp)
	movb	$0, 1680(%rsp)
	call	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorIS8_ERS7_
	movq	32(%rsp), %r10
	testq	%rdx, %rdx
	movq	%rax, %rbx
	movq	%rdx, %rbp
	je	.L566
	movq	48(%rsp), %rax
	movq	56(%rsp), %r9
	cmpq	%rax, %rdx
	sete	%dl
	testq	%rbx, %rbx
	setne	%al
	movl	%edx, %ebx
	orb	%al, %bl
	je	.L800
.L567:
	movq	48(%rsp), %rcx
	movzbl	%bl, %edi
	movq	%rbp, %rdx
	movq	%r14, %rsi
	call	_ZSt29_Rb_tree_insert_and_rebalancebPSt18_Rb_tree_node_baseS0_RS_@PLT
	addq	$1, 232(%rsp)
.L570:
	movq	1664(%rsp), %r8
.L563:
	addl	$1, 64(%r14)
	cmpq	%r12, %r8
	je	.L572
	movq	1680(%rsp), %rax
	movq	%r8, %rdi
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L572:
	addq	$8, 16(%rsp)
	movq	16(%rsp), %rax
	cmpq	%rax, 64(%rsp)
	jne	.L573
	movq	216(%rsp), %rbp
	movq	48(%rsp), %rax
	leaq	117(%rsp), %r14
	cmpq	%rax, %rbp
	jne	.L574
	jmp	.L580
	.p2align 4,,10
	.p2align 3
.L801:
	movl	$1, %edx
	movq	%r14, %rsi
	movq	%rbx, %rdi
.LEHB19:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	movq	%rax, %rbx
.L577:
	movl	64(%rbp), %esi
	movq	%rbx, %rdi
	call	_ZNSolsEi@PLT
	movb	$32, 288(%rsp)
	movq	%rax, %rdi
	movq	(%rax), %rax
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rdi,%rax)
	je	.L578
	movq	8(%rsp), %rsi
	movl	$1, %edx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
.L579:
	movq	%rbp, %rdi
	call	_ZSt18_Rb_tree_incrementPSt18_Rb_tree_node_base@PLT
	movq	%rax, %rbp
	movq	48(%rsp), %rax
	cmpq	%rax, %rbp
	je	.L580
.L574:
	movq	40(%rbp), %rdx
	movq	32(%rbp), %rsi
	leaq	_ZSt4cout(%rip), %rdi
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	movq	%rax, %rbx
	movq	(%rax), %rax
	movb	$61, 117(%rsp)
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rbx,%rax)
	jne	.L801
	movl	$61, %esi
	movq	%rbx, %rdi
	call	_ZNSo3putEc@PLT
	jmp	.L577
.L578:
	movl	$32, %esi
	call	_ZNSo3putEc@PLT
	jmp	.L579
.L551:
	testq	%rax, %rax
	je	.L553
	movq	%r12, %rdi
	jmp	.L550
	.p2align 4,,10
	.p2align 3
.L797:
	movq	8(%rsp), %rsi
	xorl	%edx, %edx
	movq	%r15, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm@PLT
	movq	%rax, 1664(%rsp)
	movq	%rax, %rdi
	movq	288(%rsp), %rax
	movq	%rax, 1680(%rsp)
.L550:
	movq	%rbx, %rdx
	movq	%rbp, %rsi
	call	memcpy@PLT
	movq	288(%rsp), %rax
	movq	1664(%rsp), %rdx
	jmp	.L552
.L580:
	movq	8(%rsp), %rdx
	leaq	.LC14(%rip), %rsi
	movq	%r15, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_
.LEHE19:
	movq	208(%rsp), %rbp
	testq	%rbp, %rbp
	je	.L693
	movq	1664(%rsp), %rax
	movq	48(%rsp), %r14
	movq	%r12, 32(%rsp)
	movq	1672(%rsp), %rbx
	movq	%rax, 16(%rsp)
	movq	%rbx, %r12
	jmp	.L587
.L585:
	movq	24(%rbp), %rbp
	testq	%rbp, %rbp
	je	.L802
.L587:
	movq	40(%rbp), %rbx
	movq	%r12, %rdx
	cmpq	%r12, %rbx
	cmovbe	%rbx, %rdx
	testq	%rdx, %rdx
	je	.L582
	movq	32(%rbp), %rdi
	movq	16(%rsp), %rsi
	call	memcmp@PLT
	testl	%eax, %eax
	jne	.L583
.L582:
	subq	%r12, %rbx
	movl	$2147483648, %eax
	cmpq	%rax, %rbx
	jge	.L584
	movabsq	$-2147483649, %rax
	cmpq	%rax, %rbx
	jle	.L585
	movl	%ebx, %eax
.L583:
	testl	%eax, %eax
	js	.L585
.L584:
	movq	%rbp, %r14
	movq	16(%rbp), %rbp
	testq	%rbp, %rbp
	jne	.L587
.L802:
	movq	48(%rsp), %rax
	movq	%r12, %rbx
	movq	32(%rsp), %r12
	cmpq	%rax, %r14
	je	.L581
	movq	40(%r14), %rbp
	movq	%rbx, %rdx
	cmpq	%rbx, %rbp
	cmovbe	%rbp, %rdx
	testq	%rdx, %rdx
	je	.L588
	movq	32(%r14), %rsi
	movq	16(%rsp), %rdi
	call	memcmp@PLT
	testl	%eax, %eax
	jne	.L589
.L588:
	movq	%rbx, %rax
	subq	%rbp, %rax
	cmpq	$2147483647, %rax
	jg	.L581
	cmpq	$-2147483648, %rax
	jl	.L693
.L589:
	testl	%eax, %eax
	cmovs	48(%rsp), %r14
.L581:
	movq	48(%rsp), %rbp
	xorl	%esi, %esi
	leaq	_ZSt4cout(%rip), %rdi
	cmpq	%rbp, %r14
	setne	%sil
.LEHB20:
	call	_ZNSo9_M_insertImEERSoT_@PLT
	movq	232(%rsp), %rsi
	movq	%rax, %rdi
	call	_ZNSo9_M_insertImEERSoT_@PLT
	movq	%rax, %rdi
	movl	$10, %esi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
.LEHE20:
	movq	%r15, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	8(%rsp), %rdx
	leaq	.LC14(%rip), %rsi
	movq	%r15, %rdi
.LEHB21:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_
	leaq	192(%rsp), %rdi
	movq	%r15, %rsi
	call	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE11equal_rangeERS7_
	movq	%rdx, %r14
	movq	%rax, %rbx
	cmpq	%rax, 216(%rsp)
	jne	.L732
	cmpq	%rdx, %rbp
	je	.L590
.L732:
	cmpq	%rax, %r14
	je	.L593
	movq	%r12, 16(%rsp)
	movq	48(%rsp), %rbp
.L592:
	movq	%rbx, %r12
	movq	%rbx, %rdi
	call	_ZSt18_Rb_tree_incrementPKSt18_Rb_tree_node_base@PLT
	movq	%r12, %rdi
	movq	%rbp, %rsi
	movq	%rax, %rbx
	call	_ZSt28_Rb_tree_rebalance_for_erasePSt18_Rb_tree_node_baseRS_@PLT
	movq	32(%rax), %rdi
	leaq	48(%rax), %rdx
	movq	%rax, %r12
	cmpq	%rdx, %rdi
	je	.L594
	movq	48(%rax), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L594:
	movl	$72, %esi
	movq	%r12, %rdi
	call	_ZdlPvm@PLT
	subq	$1, 232(%rsp)
	cmpq	%rbx, %r14
	jne	.L592
	movq	16(%rsp), %r12
.L593:
	movq	%r15, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	leaq	160(%rsp), %rax
	movq	8(%rsp), %r8
	movdqa	.LC16(%rip), %xmm0
	movq	80(%rsp), %rdi
	movq	%rax, %rcx
	movq	%r15, %rsi
	movl	$4, %edx
	movq	%rax, 48(%rsp)
	movaps	%xmm0, 1664(%rsp)
	call	_ZNSt3setIiSt4lessIiESaIiEEC1ESt16initializer_listIiERKS1_RKS2_
.LEHE21:
	movq	264(%rsp), %rbx
	leaq	248(%rsp), %rbp
	cmpq	%rbp, %rbx
	je	.L598
.L596:
	movl	32(%rbx), %esi
	leaq	_ZSt4cout(%rip), %rdi
.LEHB22:
	call	_ZNSolsEi@PLT
	movq	%rbx, %rdi
	call	_ZSt18_Rb_tree_incrementPKSt18_Rb_tree_node_base@PLT
	movq	%rax, %rbx
	cmpq	%rbp, %rax
	jne	.L596
.L598:
	movl	$10, %esi
	leaq	_ZSt4cout(%rip), %rdi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
.LEHE22:
	leaq	336(%rsp), %rax
	xorl	%ebx, %ebx
	movq	$1, 296(%rsp)
	leaq	2064(%rsp), %rbp
	movq	%rax, 288(%rsp)
	leaq	1296(%rsp), %r14
	movq	$0, 304(%rsp)
	movq	$0, 312(%rsp)
	movl	$0x3f800000, 320(%rsp)
	movq	$0, 328(%rsp)
	movq	$0, 336(%rsp)
	jmp	.L610
	.p2align 4,,10
	.p2align 3
.L600:
	movq	%rdx, 1664(%rsp)
	movq	16(%rax), %rdx
	movq	%rdx, 1680(%rsp)
.L607:
	movq	8(%rax), %rdx
	movq	8(%rsp), %rdi
	movq	%r15, %rsi
	movq	%rdx, 1672(%rsp)
	movq	%rcx, (%rax)
	movq	$0, 8(%rax)
	movb	$0, 16(%rax)
.LEHB23:
	call	_ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EEixEOS6_
.LEHE23:
	movq	1664(%rsp), %rdi
	movl	%ebx, (%rax)
	cmpq	%r12, %rdi
	je	.L608
	movq	1680(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L608:
	movq	1280(%rsp), %rdi
	cmpq	%r14, %rdi
	je	.L609
	movq	1296(%rsp), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L609:
	addl	$1, %ebx
	addq	$2, %rbp
	cmpl	$100, %ebx
	je	.L803
.L610:
	movq	%r14, 1280(%rsp)
	movl	$45, %edx
	cmpl	$9, %ebx
	jle	.L804
	movl	$2, %esi
	movq	%r13, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEmc@PLT
	movdqa	.LC55(%rip), %xmm0
	movdqa	.LC51(%rip), %xmm2
	movdqa	.LC52(%rip), %xmm3
	movdqa	.LC53(%rip), %xmm4
	movaps	%xmm0, 2128(%rsp)
	movdqa	.LC56(%rip), %xmm0
	movdqa	.LC54(%rip), %xmm5
	movaps	%xmm2, 2064(%rsp)
	movq	1280(%rsp), %rax
	movaps	%xmm0, 2144(%rsp)
	movdqa	.LC57(%rip), %xmm0
	movaps	%xmm3, 2080(%rsp)
	movaps	%xmm0, 2160(%rsp)
	movdqa	.LC58(%rip), %xmm0
	movaps	%xmm4, 2096(%rsp)
	movaps	%xmm0, 2176(%rsp)
	movdqa	.LC59(%rip), %xmm0
	movaps	%xmm5, 2112(%rsp)
	movaps	%xmm0, 2192(%rsp)
	movdqa	.LC60(%rip), %xmm0
	movaps	%xmm0, 2208(%rsp)
	movdqa	.LC61(%rip), %xmm0
	movaps	%xmm0, 2224(%rsp)
	movdqa	.LC62(%rip), %xmm0
	movaps	%xmm0, 2240(%rsp)
	movdqa	.LC63(%rip), %xmm0
	movups	%xmm0, 2249(%rsp)
	movzbl	1(%rbp), %edx
	movb	%dl, 1(%rax)
	movzbl	0(%rbp), %edx
.L686:
	movb	%dl, (%rax)
	movl	$1, %r8d
	xorl	%edx, %edx
	xorl	%esi, %esi
	leaq	.LC18(%rip), %rcx
	movq	%r13, %rdi
.LEHB24:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm@PLT
.LEHE24:
	movq	%r12, 1664(%rsp)
	movq	(%rax), %rdx
	leaq	16(%rax), %rcx
	movq	8(%rax), %rsi
	cmpq	%rcx, %rdx
	jne	.L600
	addq	$1, %rsi
	movq	%r12, %r8
	movq	%rcx, %rdx
	cmpl	$8, %esi
	jnb	.L805
.L601:
	xorl	%edi, %edi
	testb	$4, %sil
	je	.L604
	movl	(%rdx), %edi
	movl	%edi, (%r8)
	movl	$4, %edi
.L604:
	testb	$2, %sil
	je	.L605
	movzwl	(%rdx,%rdi), %r9d
	movw	%r9w, (%r8,%rdi)
	addq	$2, %rdi
.L605:
	andl	$1, %esi
	je	.L607
	movzbl	(%rdx,%rdi), %edx
	movb	%dl, (%r8,%rdi)
	jmp	.L607
.L566:
	movq	32(%r14), %rdi
	cmpq	%rdi, %r10
	je	.L571
	movq	48(%r14), %rax
	leaq	1(%rax), %rsi
	call	_ZdlPvm@PLT
.L571:
	movq	%r14, %rdi
	movl	$72, %esi
	movq	%rbx, %r14
	call	_ZdlPvm@PLT
	jmp	.L570
.L804:
	movl	$1, %esi
	movq	%r13, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEmc@PLT
	movq	1280(%rsp), %rax
	leal	48(%rbx), %edx
	jmp	.L686
.L805:
	movl	%esi, %r9d
	xorl	%edx, %edx
	andl	$-8, %r9d
.L602:
	movl	%edx, %edi
	addl	$8, %edx
	movq	(%rcx,%rdi), %r8
	movq	%r8, (%r12,%rdi)
	cmpl	%r9d, %edx
	jb	.L602
	leaq	(%r12,%rdx), %r8
	addq	%rcx, %rdx
	jmp	.L601
.L803:
	movq	304(%rsp), %rax
	xorl	%esi, %esi
	testq	%rax, %rax
	je	.L611
.L612:
	addl	40(%rax), %esi
	movq	(%rax), %rax
	testq	%rax, %rax
	jne	.L612
.L611:
	leaq	_ZSt4cout(%rip), %rdi
.LEHB25:
	call	_ZNSolsEi@PLT
	movq	%rax, %rdi
	movl	$32, %esi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movq	%rax, %rbx
	leaq	136(%rsp), %rax
	leaq	.LC19(%rip), %rsi
	movq	%r13, %rdi
	movq	%rax, %rdx
	movq	%rax, 80(%rsp)
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_
.LEHE25:
	movq	8(%rsp), %r14
	movq	%r13, %rsi
	movq	%r14, %rdi
.LEHB26:
	call	_ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EE2atERS8_
	movl	(%rax), %esi
	movq	%rbx, %rdi
	call	_ZNSolsEi@PLT
	movq	%rax, %rdi
	movl	$32, %esi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movq	%rax, %rbx
	leaq	144(%rsp), %rax
	leaq	.LC20(%rip), %rsi
	movq	%r15, %rdi
	movq	%rax, %rdx
	movq	%rax, 16(%rsp)
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_
.LEHE26:
	movq	%r15, %rsi
	movq	%r14, %rdi
	call	_ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE4findERS7_
	xorl	%esi, %esi
	movq	%rbx, %rdi
	testq	%rax, %rax
	setne	%sil
.LEHB27:
	call	_ZNSo9_M_insertImEERSoT_@PLT
	movq	48(%rsp), %xmm1
	movq	%rax, %rdi
	movl	$10, %esi
	punpcklqdq	%xmm1, %xmm1
	movaps	%xmm1, 32(%rsp)
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
.LEHE27:
	movq	%r15, %rdi
	movq	%r15, %rbx
	leaq	1676(%rsp), %rbp
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	%r13, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	.LC21(%rip), %rax
	movdqa	32(%rsp), %xmm1
	movl	$2, 1672(%rsp)
	movq	$0, 176(%rsp)
	movq	%rax, 1664(%rsp)
	movaps	%xmm1, 160(%rsp)
.L613:
	movl	$24, %edi
.LEHB28:
	call	_Znwm@PLT
.LEHE28:
	movq	%rax, %rdi
	movl	(%rbx), %eax
	movq	48(%rsp), %rsi
	addq	$4, %rbx
	movl	%eax, 16(%rdi)
	call	_ZNSt8__detail15_List_node_base7_M_hookEPS0_@PLT
	addq	$1, 176(%rsp)
	cmpq	%rbp, %rbx
	jne	.L613
	movq	48(%rsp), %r14
	leaq	118(%rsp), %rbp
	movq	%r14, %rdi
	call	_ZNSt7__cxx114listIiSaIiEE4sortEv
	movq	%r14, %rdi
	call	_ZNSt8__detail15_List_node_base10_M_reverseEv@PLT
	movq	160(%rsp), %rbx
	cmpq	%r14, %rbx
	jne	.L617
	jmp	.L621
	.p2align 4,,10
	.p2align 3
.L806:
	movl	$1, %edx
	movq	%rbp, %rsi
.LEHB29:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	movq	(%rbx), %rbx
	movq	48(%rsp), %rax
	cmpq	%rax, %rbx
	je	.L621
.L617:
	movl	16(%rbx), %esi
	leaq	_ZSt4cout(%rip), %rdi
	call	_ZNSolsEi@PLT
	movb	$44, 118(%rsp)
	movq	%rax, %rdi
	movq	(%rax), %rax
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rdi,%rax)
	jne	.L806
	movl	$44, %esi
	call	_ZNSo3putEc@PLT
	movq	(%rbx), %rbx
	movq	48(%rsp), %rax
	cmpq	%rax, %rbx
	jne	.L617
.L621:
	movl	$10, %esi
	leaq	_ZSt4cout(%rip), %rdi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movq	%r15, %rdi
	call	_ZNSt7__cxx1118basic_stringstreamIcSt11char_traitsIcESaIcEEC1Ev@PLT
.LEHE29:
	movl	$1, %esi
	movq	%r12, %rdi
.LEHB30:
	call	_ZNSolsEi@PLT
	movq	%rax, %rdi
	movl	$32, %esi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movsd	.LC22(%rip), %xmm0
	movq	%rax, %rdi
	call	_ZNSo9_M_insertIdEERSoT_@PLT
	movq	%rax, %rdi
	leaq	.LC23(%rip), %rsi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
.LEHE30:
	leaq	368(%rsp), %rax
	xorl	%ecx, %ecx
	leaq	120(%rsp), %rsi
	movq	%r15, %rdi
	movq	%rax, 352(%rsp)
	leaq	352(%rsp), %rax
	movq	%rcx, 360(%rsp)
	movb	$0, 368(%rsp)
	movq	%rax, 64(%rsp)
.LEHB31:
	call	_ZNSirsERi@PLT
	movq	%rax, %rdi
	leaq	128(%rsp), %rsi
	leaq	352(%rsp), %rax
	movq	%rax, 64(%rsp)
	call	_ZNSi10_M_extractIdEERSiRT_@PLT
	leaq	352(%rsp), %rbx
	movq	%rax, %rdi
	movq	%rbx, %rsi
	movq	%rbx, 64(%rsp)
	call	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE@PLT
	movl	120(%rsp), %esi
	leaq	_ZSt4cout(%rip), %rdi
	call	_ZNSolsEi@PLT
	movq	%rax, %rdi
	movl	$47, %esi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movsd	128(%rsp), %xmm0
	movq	%rax, %rdi
	call	_ZNSo9_M_insertIdEERSoT_@PLT
	movq	%rax, %rdi
	movl	$47, %esi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movq	360(%rsp), %rdx
	movq	352(%rsp), %rsi
	movq	%rax, %rdi
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	movq	%rax, %rdi
	movl	$32, %esi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movl	1824(%rsp), %esi
	movq	%rax, %rdi
	shrl	%esi
	andl	$1, %esi
	call	_ZNSo9_M_insertIbEERSoT_@PLT
	movq	%rax, %rdi
	movl	$10, %esi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movq	16(%rsp), %rdx
	leaq	.LC24(%rip), %rsi
	movq	%r13, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_
.LEHE31:
	leaq	896(%rsp), %r14
	movl	$8, %edx
	movq	%r13, %rsi
	movq	%r14, %rdi
.LEHB32:
	call	_ZNSt7__cxx1119basic_istringstreamIcSt11char_traitsIcESaIcEEC1ERKNS_12basic_stringIcS2_S3_EESt13_Ios_Openmode@PLT
.LEHE32:
	movq	%r13, %rdi
	leaq	124(%rsp), %rbp
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	%rbp, %rsi
	movq	%r14, %rdi
.LEHB33:
	call	_ZNSirsERi@PLT
	movl	124(%rsp), %esi
	leaq	_ZSt4cout(%rip), %rdi
	call	_ZNSolsEi@PLT
	movq	896(%rsp), %rax
	movq	%rbp, %rsi
	movq	%r14, %rdi
	movq	-24(%rax), %rdx
	addq	%r14, %rdx
	movl	24(%rdx), %eax
	andl	$-75, %eax
	orl	$8, %eax
	movl	%eax, 24(%rdx)
	call	_ZNSirsERi@PLT
	movl	$32, %esi
	leaq	_ZSt4cout(%rip), %rdi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movl	124(%rsp), %esi
	movq	%rax, %rdi
	call	_ZNSolsEi@PLT
	movq	(%rax), %rdx
	movq	%rbx, %rsi
	movq	%r14, %rdi
	addq	-24(%rdx), %rax
	movl	24(%rax), %edx
	andl	$-75, %edx
	orl	$2, %edx
	movl	%edx, 24(%rax)
	call	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE@PLT
	movq	360(%rsp), %rdx
	movq	352(%rsp), %rsi
	leaq	_ZSt4cout(%rip), %rdi
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	movq	896(%rsp), %rax
	movq	%rbp, %rsi
	movq	%r14, %rdi
	movq	-24(%rax), %rdx
	addq	%r14, %rdx
	movl	24(%rdx), %eax
	andl	$-75, %eax
	orl	$2, %eax
	movl	%eax, 24(%rdx)
	call	_ZNSirsERi@PLT
	leaq	116(%rsp), %rsi
	movq	%r14, %rdi
	call	_ZStrsIcSt11char_traitsIcEERSt13basic_istreamIT_T0_ES6_RS3_@PLT
	movl	124(%rsp), %esi
	leaq	_ZSt4cout(%rip), %rdi
	call	_ZNSolsEi@PLT
	movsbl	116(%rsp), %esi
	movq	%rax, %rdi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
.LEHE33:
	leaq	400(%rsp), %rax
	xorl	%edx, %edx
	movb	$0, 400(%rsp)
	leaq	_ZNKSt5ctypeIcE8do_widenEc(%rip), %r12
	movq	%rax, 384(%rsp)
	movq	896(%rsp), %rax
	movq	%rdx, 392(%rsp)
	movq	-24(%rax), %rax
	movq	1136(%rsp,%rax), %rbx
	leaq	384(%rsp), %rax
	movq	%rax, 32(%rsp)
	leaq	119(%rsp), %rax
	movq	%rax, 56(%rsp)
	testq	%rbx, %rbx
	jne	.L622
	jmp	.L628
	.p2align 4,,10
	.p2align 3
.L808:
	movsbl	67(%rbx), %edx
.L630:
	movq	32(%rsp), %rsi
	movq	%r14, %rdi
.LEHB34:
	call	_ZSt7getlineIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EES4_@PLT
	movq	(%rax), %rdx
	movq	-24(%rdx), %rdx
	testb	$5, 32(%rax,%rdx)
	jne	.L807
	leaq	_ZSt4cout(%rip), %rcx
	movb	$91, 119(%rsp)
	movq	(%rcx), %rax
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rcx,%rax)
	je	.L624
	movq	56(%rsp), %rsi
	movl	$1, %edx
	movq	%rcx, %rdi
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	movq	%rax, %rdi
.L625:
	movq	392(%rsp), %rdx
	movq	384(%rsp), %rsi
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	movb	$93, 136(%rsp)
	movq	%rax, %rdi
	movq	(%rax), %rax
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rdi,%rax)
	je	.L626
	movq	80(%rsp), %rsi
	movl	$1, %edx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
.L627:
	movq	896(%rsp), %rax
	movq	-24(%rax), %rax
	movq	1136(%rsp,%rax), %rbx
	testq	%rbx, %rbx
	je	.L628
.L622:
	cmpb	$0, 56(%rbx)
	jne	.L808
	movq	%rbx, %rdi
	call	_ZNKSt5ctypeIcE13_M_widen_initEv@PLT
	movq	(%rbx), %rax
	movl	$10, %edx
	movq	48(%rax), %rax
	cmpq	%r12, %rax
	je	.L630
	movl	$10, %esi
	movq	%rbx, %rdi
	call	*%rax
	movsbl	%al, %edx
	jmp	.L630
.L626:
	movl	$93, %esi
	call	_ZNSo3putEc@PLT
	jmp	.L627
.L624:
	movl	$91, %esi
	leaq	_ZSt4cout(%rip), %rdi
	call	_ZNSo3putEc@PLT
	leaq	_ZSt4cout(%rip), %rdi
	jmp	.L625
.L807:
	movl	$10, %esi
	leaq	_ZSt4cout(%rip), %rdi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movq	16(%rsp), %rbx
	leaq	512(%rsp), %r12
	leaq	.LC25(%rip), %rsi
	movq	%r12, %rdi
	movq	%rbx, %rdx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_
.LEHE34:
	movl	$8, %edx
	movq	%r12, %rsi
	movq	%r13, %rdi
.LEHB35:
	call	_ZNSt7__cxx1119basic_istringstreamIcSt11char_traitsIcESaIcEEC1ERKNS_12basic_stringIcS2_S3_EESt13_Ios_Openmode@PLT
.LEHE35:
	movq	%r12, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	%rbp, %rsi
	movq	%r13, %rdi
.LEHB36:
	call	_ZNSirsERi@PLT
	xorl	%esi, %esi
	testb	$5, 1432(%rsp)
	leaq	_ZSt4cout(%rip), %rdi
	setne	%sil
	call	_ZNSo9_M_insertIbEERSoT_@PLT
	movl	124(%rsp), %esi
	movq	%rax, %rdi
	call	_ZNSolsEi@PLT
	movq	%rax, %rdi
	movl	$10, %esi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	leaq	416(%rsp), %rax
	movq	%rbx, %rdx
	leaq	.LC26(%rip), %rsi
	movq	%rax, %rdi
	movq	%rax, 72(%rsp)
	movq	%rax, %rbx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_
.LEHE36:
	movl	$7, %r8d
	movl	$5, %edx
	xorl	%esi, %esi
	movq	%rbx, %rdi
	leaq	.LC27(%rip), %rcx
.LEHB37:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7replaceEmmPKcm@PLT
	leaq	.LC28(%rip), %rdx
	movl	$3, %esi
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6insertEmPKc@PLT
	leaq	528(%rsp), %rax
	movl	$120, %edx
	movl	$20, %esi
	movq	%r12, %rdi
	movq	%rax, 512(%rsp)
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEmc@PLT
.LEHE37:
	movq	520(%rsp), %rdx
	movq	512(%rsp), %rsi
	movabsq	$4611686018427387903, %rax
	subq	424(%rsp), %rax
	cmpq	%rdx, %rax
	jb	.L809
	movq	72(%rsp), %rdi
.LEHB38:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@PLT
.LEHE38:
	movq	%r12, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	424(%rsp), %rcx
	cmpq	$4, %rcx
	jbe	.L810
	leaq	-5(%rcx), %rdx
	movl	$2, %eax
	movq	72(%rsp), %rbp
	movl	$5, %esi
	cmpq	%rax, %rdx
	cmova	%rax, %rdx
	movq	%rbp, %rdi
.LEHB39:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE8_M_eraseEmm@PLT
	movq	424(%rsp), %rdx
	movq	416(%rsp), %rsi
	leaq	_ZSt4cout(%rip), %rdi
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	movq	%rax, %rdi
	movl	$32, %esi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	leaq	.LC32(%rip), %rsi
	movq	%rbp, %rdi
	xorl	%edx, %edx
	movq	%rax, %rbx
	call	_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4findEPKcm@PLT
	movq	%rbx, %rdi
	movq	%rax, %rsi
	call	_ZNSo9_M_insertImEERSoT_@PLT
	movq	%rax, %rdi
	movl	$32, %esi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movl	$6, %ecx
	movl	$3, %edx
	movq	%rbp, %rsi
	movq	%r12, %rdi
	movq	%rax, %rbx
	call	_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6substrEmm@PLT
.LEHE39:
	movq	520(%rsp), %rdx
	movq	512(%rsp), %rsi
	movq	%rbx, %rdi
.LEHB40:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	movq	%rax, %rdi
	movl	$32, %esi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movl	$120, %esi
	movq	%rbp, %rdi
	orq	$-1, %rdx
	movq	%rax, %rbx
	call	_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE5rfindEcm@PLT
	movq	%rbx, %rdi
	movq	%rax, %rsi
	call	_ZNSo9_M_insertImEERSoT_@PLT
	movq	%rax, %rdi
	movl	$32, %esi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movq	424(%rsp), %rsi
	movq	416(%rsp), %rdi
	leaq	.LC33(%rip), %rdx
	movq	%rax, %rbx
	call	_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc.isra.0
	movq	%rbx, %rdi
	shrl	$31, %eax
	movl	%eax, %esi
	call	_ZNSo9_M_insertIbEERSoT_@PLT
	movq	424(%rsp), %rsi
	movq	416(%rsp), %rdi
	leaq	.LC34(%rip), %rdx
	movq	%rax, %rbx
	call	_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7compareEPKc.isra.0
	movq	%rbx, %rdi
	movl	%eax, %esi
	call	_ZNSolsEi@PLT
	movq	%rax, %rdi
	movl	$10, %esi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
.LEHE40:
	movq	%r12, %rdi
	leaq	448(%rsp), %rbp
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	leaq	118(%rsp), %rdx
	leaq	.LC35(%rip), %rsi
	movq	%rbp, %rdi
.LEHB41:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_
.LEHE41:
	movq	448(%rsp), %rdx
	movq	__isoc23_strtol@GOTPCREL(%rip), %rdi
	movl	$10, %r8d
	xorl	%ecx, %ecx
	leaq	.LC36(%rip), %rsi
.LEHB42:
	call	_ZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PmS9_
	pxor	%xmm6, %xmm6
	leaq	480(%rsp), %rdi
	leaq	119(%rsp), %rdx
	cvtsi2sdl	%eax, %xmm6
	leaq	.LC37(%rip), %rsi
	movq	%rdi, 56(%rsp)
	movsd	%xmm6, 104(%rsp)
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_
.LEHE42:
	movq	480(%rsp), %rax
	movq	%rax, 88(%rsp)
	call	__errno_location@PLT
	movq	16(%rsp), %rsi
	movq	88(%rsp), %rdi
	movl	(%rax), %ecx
	movq	%rax, %rbx
	xorl	%eax, %eax
	movl	%eax, (%rbx)
	movl	%ecx, 100(%rsp)
	call	strtod@PLT
	movq	88(%rsp), %rax
	cmpq	144(%rsp), %rax
	je	.L811
	movl	(%rbx), %eax
	cmpl	$34, %eax
	je	.L812
	testl	%eax, %eax
	jne	.L640
	movl	100(%rsp), %eax
	movl	%eax, (%rbx)
.L640:
	addsd	104(%rsp), %xmm0
	leaq	_ZSt4cout(%rip), %rdi
.LEHB43:
	call	_ZNSo9_M_insertIdEERSoT_@PLT
	movq	%rax, %rdi
	movl	$32, %esi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movsd	.LC39(%rip), %xmm0
	movq	%rax, %rbx
	movq	%r12, %rdi
	movq	vsnprintf@GOTPCREL(%rip), %rsi
	leaq	.LC40(%rip), %rcx
	movl	$328, %edx
	movl	$1, %eax
	call	_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_mPKS8_P13__va_list_tagEmSB_z
.LEHE43:
	movq	520(%rsp), %rdx
	movq	512(%rsp), %rsi
	movq	%rbx, %rdi
.LEHB44:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	movq	%rax, %rdi
	movl	$32, %esi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movapd	.LC41(%rip), %xmm0
	movq	16(%rsp), %rsi
	movq	%rax, %rdi
	movaps	%xmm0, 144(%rsp)
	call	_ZStlsIdcSt11char_traitsIcEERSt13basic_ostreamIT0_T1_ES6_RKSt7complexIT_E@PLT
	movq	%rax, %rdi
	movl	$32, %esi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movq	80(%rsp), %rsi
	movq	%rax, %rdi
	movq	$77, 136(%rsp)
	call	_ZStlsIcSt11char_traitsIcELm8EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE
	movq	%rax, %rdi
	movl	$10, %esi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
.LEHE44:
	movq	%r12, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	56(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	%rbp, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	%r12, %rdi
.LEHB45:
	call	_ZNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEEC1Ev@PLT
.LEHE45:
	movq	512(%rsp), %rax
	leaq	.LC42(%rip), %rsi
	movq	%r12, %rdi
	movq	-24(%rax), %rax
	movq	$5, 528(%rsp,%rax)
.LEHB46:
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
	movq	%rax, %rdi
	movq	(%rax), %rax
	leaq	.LC43(%rip), %rsi
	movq	-24(%rax), %rcx
	addq	%rdi, %rcx
	movl	24(%rcx), %eax
	movq	$5, 16(%rcx)
	andb	$79, %al
	orl	$32, %eax
	movl	%eax, 24(%rcx)
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
	movq	%rax, %rdi
	movl	$46, %esi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	leaq	520(%rsp), %rbx
	movq	%rbp, %rdi
	movq	%rbx, %rsi
	call	_ZNKSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEE3strEv@PLT
.LEHE46:
	movq	456(%rsp), %rdx
	movq	448(%rsp), %rsi
	leaq	_ZSt4cout(%rip), %rdi
.LEHB47:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	movq	%rbx, %rsi
	movq	56(%rsp), %rbx
	movq	%rax, 80(%rsp)
	movq	%rbx, %rdi
	call	_ZNKSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEE3strEv@PLT
.LEHE47:
	movq	488(%rsp), %rsi
	movq	80(%rsp), %rdi
.LEHB48:
	call	_ZNSo9_M_insertImEERSoT_@PLT
	movq	%rax, %rdi
	movl	$10, %esi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
.LEHE48:
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	%rbp, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	16(%rsp), %rdx
	leaq	.LC20(%rip), %rsi
	movq	%rbx, %rdi
.LEHB49:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_
.LEHE49:
	movq	480(%rsp), %rdx
	movq	__isoc23_strtol@GOTPCREL(%rip), %rdi
	movl	$10, %r8d
	xorl	%ecx, %ecx
	leaq	.LC36(%rip), %rsi
.LEHB50:
	call	_ZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PmS9_
.LEHE50:
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
.L674:
	movq	16(%rsp), %rdx
	movq	56(%rsp), %rdi
	leaq	.LC34(%rip), %rsi
.LEHB51:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_
.LEHE51:
	movq	488(%rsp), %rdx
	cmpq	$4, %rdx
	jbe	.L813
	movq	56(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
.L647:
	xorl	%ebx, %ebx
	leaq	_ZSt3cin(%rip), %rbp
	jmp	.L648
.L649:
	addl	144(%rsp), %ebx
.L648:
	movq	16(%rsp), %rsi
	movq	%rbp, %rdi
.LEHB52:
	call	_ZNSirsERi@PLT
	movq	(%rax), %rdx
	movq	-24(%rdx), %rdx
	testb	$5, 32(%rax,%rdx)
	je	.L649
	leaq	.LC45(%rip), %rsi
	leaq	_ZSt4cout(%rip), %rdi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
	movq	%rax, %rdi
	movl	%ebx, %esi
	call	_ZNSolsEi@PLT
	movq	%rax, %rdi
	movl	$32, %esi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movl	48+_ZSt3cin(%rip), %esi
	movq	%rax, %rdi
	shrl	%esi
	andl	$1, %esi
	call	_ZNSo9_M_insertIbEERSoT_@PLT
	movq	%rax, %rdi
	movl	$10, %esi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movsd	.LC46(%rip), %xmm0
	leaq	_ZSt4cout(%rip), %rdi
	call	_ZNSo9_M_insertIdEERSoT_@PLT
	movq	%rax, %rdi
	movl	$32, %esi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movsd	.LC47(%rip), %xmm0
	pxor	%xmm1, %xmm1
	movq	%rax, %rdi
	divsd	%xmm1, %xmm0
	call	_ZNSo9_M_insertIdEERSoT_@PLT
	movq	%rax, %rdi
	movl	$32, %esi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movsd	.LC49(%rip), %xmm0
	movq	%rax, %rdi
	call	_ZNSo9_M_insertIdEERSoT_@PLT
	movq	%rax, %rdi
	call	_ZNSo5flushEv@PLT
	movl	$10, %esi
	leaq	_ZSt4cout(%rip), %rdi
	call	_ZNSo3putEc@PLT
	movq	%rax, %rdi
	movl	$4, %edx
	leaq	.LC50(%rip), %rsi
	call	_ZNSo5writeEPKcl@PLT
.LEHE52:
	movq	%r12, %rdi
	call	_ZNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEED1Ev@PLT
	movq	72(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	%r13, %rdi
	call	_ZNSt7__cxx1119basic_istringstreamIcSt11char_traitsIcESaIcEED1Ev@PLT
	movq	32(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	%r14, %rdi
	call	_ZNSt7__cxx1119basic_istringstreamIcSt11char_traitsIcESaIcEED1Ev@PLT
	movq	64(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	%r15, %rdi
	call	_ZNSt7__cxx1118basic_stringstreamIcSt11char_traitsIcESaIcEED1Ev@PLT
	movq	48(%rsp), %rdi
	call	_ZNSt7__cxx1110_List_baseIiSaIiEE8_M_clearEv
	movq	8(%rsp), %rdi
	call	_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEED1Ev
	movq	256(%rsp), %rdi
	call	_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE8_M_eraseEPSt13_Rb_tree_nodeIiE.isra.0
	movq	208(%rsp), %rdi
	call	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE8_M_eraseEPSt13_Rb_tree_nodeIS8_E.isra.0
	movq	2280(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L788
	addq	$2296, %rsp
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
.L689:
	.cfi_restore_state
	movq	48(%rsp), %r14
	jmp	.L554
.L799:
	leal	1(%r9), %ecx
	movq	%r10, %rdi
	movq	%r12, %rsi
	rep movsb
	jmp	.L565
.L795:
	movq	240(%rbp), %rdi
	movl	$32, %esi
.LEHB53:
	call	_ZNKSt9basic_iosIcSt11char_traitsIcEE5widenEc.isra.0
	movb	$1, 225(%rbp)
	jmp	.L546
.L794:
	movq	240(%rbp), %rdi
	movl	$32, %esi
	call	_ZNKSt9basic_iosIcSt11char_traitsIcEE5widenEc.isra.0
.LEHE53:
	movq	(%rbx), %rax
	movb	$1, 225(%rbp)
	movq	-24(%rax), %rdx
	addq	%rbx, %rdx
	jmp	.L545
.L800:
	movq	40(%rbp), %rcx
	movq	%r9, %rdx
	cmpq	%r9, %rcx
	cmovbe	%rcx, %rdx
	testq	%rdx, %rdx
	je	.L568
	movq	32(%rbp), %rsi
	movq	32(%r14), %rdi
	movq	%rcx, 32(%rsp)
	call	memcmp@PLT
	movq	32(%rsp), %rcx
	movq	56(%rsp), %r9
	testl	%eax, %eax
	jne	.L569
.L568:
	movq	%r9, %rax
	subq	%rcx, %rax
	cmpq	$2147483647, %rax
	jg	.L567
	cmpq	$-2147483648, %rax
	jl	.L690
.L569:
	shrl	$31, %eax
	movl	%eax, %ebx
	jmp	.L567
.L693:
	movq	48(%rsp), %r14
	jmp	.L581
.L590:
	movq	208(%rsp), %rdi
	call	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE8_M_eraseEPSt13_Rb_tree_nodeIS8_E.isra.0
	movq	48(%rsp), %rax
	xorl	%esi, %esi
	xorl	%edi, %edi
	movq	%rsi, 208(%rsp)
	movq	%rax, 216(%rsp)
	movq	%rax, 224(%rsp)
	movq	%rdi, 232(%rsp)
	jmp	.L593
.L628:
	movq	2280(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L788
	leaq	384(%rsp), %rax
	movq	%rax, 32(%rsp)
.LEHB54:
	call	_ZSt16__throw_bad_castv@PLT
.LEHE54:
.L809:
	movq	2280(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L788
	leaq	.LC29(%rip), %rdi
.LEHB55:
	call	_ZSt20__throw_length_errorPKc@PLT
.LEHE55:
.L810:
	movq	2280(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L788
	movl	$5, %edx
	leaq	.LC30(%rip), %rsi
	leaq	.LC31(%rip), %rdi
	xorl	%eax, %eax
.LEHB56:
	call	_ZSt24__throw_out_of_range_fmtPKcz@PLT
.LEHE56:
.L811:
	movq	2280(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L788
	leaq	.LC38(%rip), %rdi
.LEHB57:
	call	_ZSt24__throw_invalid_argumentPKc@PLT
.L812:
	movq	2280(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L788
	leaq	.LC38(%rip), %rdi
	call	_ZSt20__throw_out_of_rangePKc@PLT
.LEHE57:
.L796:
	movq	2280(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L788
	leaq	.LC1(%rip), %rdi
.LEHB58:
	call	_ZSt19__throw_logic_errorPKc@PLT
.LEHE58:
.L788:
	call	__stack_chk_fail@PLT
.L690:
	movl	$1, %ebx
	jmp	.L567
.L813:
	movq	2280(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L788
	movl	$4, %esi
	leaq	.LC44(%rip), %rdi
	xorl	%eax, %eax
.LEHB59:
	call	_ZSt24__throw_out_of_range_fmtPKcz@PLT
.LEHE59:
.L700:
	endbr64
	movq	%rax, %rbx
	jmp	.L654
.L723:
	endbr64
	movq	%rax, %rbx
	jmp	.L668
.L697:
	endbr64
	movq	%rax, %rbx
	jmp	.L650
.L719:
	endbr64
	movq	%rax, %rbx
	jmp	.L644
.L708:
	endbr64
	movq	%rax, %rbx
	jmp	.L682
.L701:
	endbr64
	movq	%rax, %rbx
	jmp	.L684
.L698:
	endbr64
	movq	%rax, %rbx
	jmp	.L652
.L715:
	endbr64
	movq	%rax, %rbx
	jmp	.L664
.L713:
	endbr64
	movq	%rax, %rbx
	jmp	.L661
.L725:
	endbr64
	movq	%rax, %rbx
	movq	%rdx, %rbp
	jmp	.L671
.L705:
	endbr64
	movq	%rax, %rbx
	jmp	.L658
.L721:
	endbr64
	movq	%rax, %rbx
	jmp	.L670
.L710:
	endbr64
	movq	%rax, %rbx
	jmp	.L659
.L699:
	endbr64
	movq	%rax, %rbx
	jmp	.L653
.L703:
	endbr64
	movq	%rax, %rbx
	jmp	.L655
.L717:
	endbr64
	movq	%rax, %rbx
	jmp	.L665
.L731:
	endbr64
	jmp	.L642
.L724:
	endbr64
	movq	%rax, %rbx
	movq	%rdx, %rbp
	jmp	.L672
.L706:
	endbr64
	movq	%rax, %rbx
	jmp	.L657
.L720:
	endbr64
	movq	%rax, %rbx
	jmp	.L666
.L709:
	endbr64
	movq	%rax, %rbx
	jmp	.L660
.L727:
	endbr64
	movq	%rax, %rbx
	movq	%rdx, %rbp
	jmp	.L677
.L704:
	endbr64
	movq	%rax, %rbx
	jmp	.L616
.L716:
	endbr64
	movq	%rax, %rbx
	jmp	.L665
.L711:
	endbr64
	movq	%rax, %rbx
	jmp	.L681
.L730:
	endbr64
	movq	%rax, %rbx
	jmp	.L683
.L712:
	endbr64
	movq	%rax, %rbx
	jmp	.L662
.L728:
	endbr64
	movq	%rax, %rbx
	movq	%rdx, %rbp
	jmp	.L676
.L722:
	endbr64
	movq	%rax, %rbx
	jmp	.L669
.L702:
	endbr64
	movq	%rax, %rbx
	jmp	.L658
.L718:
	endbr64
	movq	%rax, %rbx
	jmp	.L667
.L714:
	endbr64
	movq	%rax, %rbx
	jmp	.L680
.L707:
	endbr64
	movq	%rax, %rbx
	jmp	.L683
	.section	.gcc_except_table,"a",@progbits
	.align 4
.LLSDA5129:
	.byte	0xff
	.byte	0x9b
	.uleb128 .LLSDATT5129-.LLSDATTD5129
.LLSDATTD5129:
	.byte	0x1
	.uleb128 .LLSDACSE5129-.LLSDACSB5129
.LLSDACSB5129:
	.uleb128 .LEHB16-.LFB5129
	.uleb128 .LEHE16-.LEHB16
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB17-.LFB5129
	.uleb128 .LEHE17-.LEHB17
	.uleb128 .L697-.LFB5129
	.uleb128 0
	.uleb128 .LEHB18-.LFB5129
	.uleb128 .LEHE18-.LEHB18
	.uleb128 .L698-.LFB5129
	.uleb128 0
	.uleb128 .LEHB19-.LFB5129
	.uleb128 .LEHE19-.LEHB19
	.uleb128 .L699-.LFB5129
	.uleb128 0
	.uleb128 .LEHB20-.LFB5129
	.uleb128 .LEHE20-.LEHB20
	.uleb128 .L700-.LFB5129
	.uleb128 0
	.uleb128 .LEHB21-.LFB5129
	.uleb128 .LEHE21-.LEHB21
	.uleb128 .L699-.LFB5129
	.uleb128 0
	.uleb128 .LEHB22-.LFB5129
	.uleb128 .LEHE22-.LEHB22
	.uleb128 .L701-.LFB5129
	.uleb128 0
	.uleb128 .LEHB23-.LFB5129
	.uleb128 .LEHE23-.LEHB23
	.uleb128 .L703-.LFB5129
	.uleb128 0
	.uleb128 .LEHB24-.LFB5129
	.uleb128 .LEHE24-.LEHB24
	.uleb128 .L702-.LFB5129
	.uleb128 0
	.uleb128 .LEHB25-.LFB5129
	.uleb128 .LEHE25-.LEHB25
	.uleb128 .L704-.LFB5129
	.uleb128 0
	.uleb128 .LEHB26-.LFB5129
	.uleb128 .LEHE26-.LEHB26
	.uleb128 .L705-.LFB5129
	.uleb128 0
	.uleb128 .LEHB27-.LFB5129
	.uleb128 .LEHE27-.LEHB27
	.uleb128 .L706-.LFB5129
	.uleb128 0
	.uleb128 .LEHB28-.LFB5129
	.uleb128 .LEHE28-.LEHB28
	.uleb128 .L730-.LFB5129
	.uleb128 0
	.uleb128 .LEHB29-.LFB5129
	.uleb128 .LEHE29-.LEHB29
	.uleb128 .L707-.LFB5129
	.uleb128 0
	.uleb128 .LEHB30-.LFB5129
	.uleb128 .LEHE30-.LEHB30
	.uleb128 .L708-.LFB5129
	.uleb128 0
	.uleb128 .LEHB31-.LFB5129
	.uleb128 .LEHE31-.LEHB31
	.uleb128 .L709-.LFB5129
	.uleb128 0
	.uleb128 .LEHB32-.LFB5129
	.uleb128 .LEHE32-.LEHB32
	.uleb128 .L710-.LFB5129
	.uleb128 0
	.uleb128 .LEHB33-.LFB5129
	.uleb128 .LEHE33-.LEHB33
	.uleb128 .L711-.LFB5129
	.uleb128 0
	.uleb128 .LEHB34-.LFB5129
	.uleb128 .LEHE34-.LEHB34
	.uleb128 .L712-.LFB5129
	.uleb128 0
	.uleb128 .LEHB35-.LFB5129
	.uleb128 .LEHE35-.LEHB35
	.uleb128 .L713-.LFB5129
	.uleb128 0
	.uleb128 .LEHB36-.LFB5129
	.uleb128 .LEHE36-.LEHB36
	.uleb128 .L714-.LFB5129
	.uleb128 0
	.uleb128 .LEHB37-.LFB5129
	.uleb128 .LEHE37-.LEHB37
	.uleb128 .L715-.LFB5129
	.uleb128 0
	.uleb128 .LEHB38-.LFB5129
	.uleb128 .LEHE38-.LEHB38
	.uleb128 .L716-.LFB5129
	.uleb128 0
	.uleb128 .LEHB39-.LFB5129
	.uleb128 .LEHE39-.LEHB39
	.uleb128 .L715-.LFB5129
	.uleb128 0
	.uleb128 .LEHB40-.LFB5129
	.uleb128 .LEHE40-.LEHB40
	.uleb128 .L717-.LFB5129
	.uleb128 0
	.uleb128 .LEHB41-.LFB5129
	.uleb128 .LEHE41-.LEHB41
	.uleb128 .L715-.LFB5129
	.uleb128 0
	.uleb128 .LEHB42-.LFB5129
	.uleb128 .LEHE42-.LEHB42
	.uleb128 .L718-.LFB5129
	.uleb128 0
	.uleb128 .LEHB43-.LFB5129
	.uleb128 .LEHE43-.LEHB43
	.uleb128 .L719-.LFB5129
	.uleb128 0
	.uleb128 .LEHB44-.LFB5129
	.uleb128 .LEHE44-.LEHB44
	.uleb128 .L720-.LFB5129
	.uleb128 0
	.uleb128 .LEHB45-.LFB5129
	.uleb128 .LEHE45-.LEHB45
	.uleb128 .L715-.LFB5129
	.uleb128 0
	.uleb128 .LEHB46-.LFB5129
	.uleb128 .LEHE46-.LEHB46
	.uleb128 .L721-.LFB5129
	.uleb128 0
	.uleb128 .LEHB47-.LFB5129
	.uleb128 .LEHE47-.LEHB47
	.uleb128 .L722-.LFB5129
	.uleb128 0
	.uleb128 .LEHB48-.LFB5129
	.uleb128 .LEHE48-.LEHB48
	.uleb128 .L723-.LFB5129
	.uleb128 0
	.uleb128 .LEHB49-.LFB5129
	.uleb128 .LEHE49-.LEHB49
	.uleb128 .L724-.LFB5129
	.uleb128 0x3
	.uleb128 .LEHB50-.LFB5129
	.uleb128 .LEHE50-.LEHB50
	.uleb128 .L725-.LFB5129
	.uleb128 0x3
	.uleb128 .LEHB51-.LFB5129
	.uleb128 .LEHE51-.LEHB51
	.uleb128 .L727-.LFB5129
	.uleb128 0x5
	.uleb128 .LEHB52-.LFB5129
	.uleb128 .LEHE52-.LEHB52
	.uleb128 .L721-.LFB5129
	.uleb128 0
	.uleb128 .LEHB53-.LFB5129
	.uleb128 .LEHE53-.LEHB53
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB54-.LFB5129
	.uleb128 .LEHE54-.LEHB54
	.uleb128 .L712-.LFB5129
	.uleb128 0
	.uleb128 .LEHB55-.LFB5129
	.uleb128 .LEHE55-.LEHB55
	.uleb128 .L716-.LFB5129
	.uleb128 0
	.uleb128 .LEHB56-.LFB5129
	.uleb128 .LEHE56-.LEHB56
	.uleb128 .L715-.LFB5129
	.uleb128 0
	.uleb128 .LEHB57-.LFB5129
	.uleb128 .LEHE57-.LEHB57
	.uleb128 .L731-.LFB5129
	.uleb128 0
	.uleb128 .LEHB58-.LFB5129
	.uleb128 .LEHE58-.LEHB58
	.uleb128 .L699-.LFB5129
	.uleb128 0
	.uleb128 .LEHB59-.LFB5129
	.uleb128 .LEHE59-.LEHB59
	.uleb128 .L728-.LFB5129
	.uleb128 0x5
.LLSDACSE5129:
	.byte	0
	.byte	0
	.byte	0x1
	.byte	0x7d
	.byte	0x2
	.byte	0x7b
	.align 4
	.long	DW.ref._ZTISt12out_of_range-.
	.long	DW.ref._ZTISt16invalid_argument-.
.LLSDATT5129:
	.section	.text.startup
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDAC5129
	.type	main.cold, @function
main.cold:
.LFSB5129:
.L668:
	.cfi_def_cfa_offset 2352
	.cfi_offset 3, -56
	.cfi_offset 6, -48
	.cfi_offset 12, -40
	.cfi_offset 13, -32
	.cfi_offset 14, -24
	.cfi_offset 15, -16
	movq	56(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
.L669:
	movq	%rbp, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
.L670:
	movq	%r12, %rdi
	call	_ZNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEED1Ev@PLT
.L664:
	movq	72(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
.L680:
	movq	%r13, %rdi
	call	_ZNSt7__cxx1119basic_istringstreamIcSt11char_traitsIcESaIcEED1Ev@PLT
.L662:
	movq	32(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
.L681:
	movq	%r14, %rdi
	call	_ZNSt7__cxx1119basic_istringstreamIcSt11char_traitsIcESaIcEED1Ev@PLT
.L660:
	movq	64(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
.L682:
	movq	%r15, %rdi
	call	_ZNSt7__cxx1118basic_stringstreamIcSt11char_traitsIcESaIcEED1Ev@PLT
.L683:
	movq	48(%rsp), %rdi
	call	_ZNSt7__cxx1110_List_baseIiSaIiEE8_M_clearEv
.L616:
	movq	8(%rsp), %rdi
	call	_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEED1Ev
.L684:
	movq	256(%rsp), %rdi
	call	_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE8_M_eraseEPSt13_Rb_tree_nodeIiE.isra.0
.L653:
	movq	208(%rsp), %rdi
	call	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE8_M_eraseEPSt13_Rb_tree_nodeIS8_E.isra.0
	movq	2280(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L793
.L685:
	movq	%rbx, %rdi
.LEHB60:
	call	_Unwind_Resume@PLT
.LEHE60:
.L671:
	movq	56(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
.L672:
	subq	$1, %rbp
	jne	.L670
	movq	%rbx, %rdi
	call	__cxa_begin_catch@PLT
	movq	%rax, %rdi
	movq	(%rax), %rax
	call	*16(%rax)
	leaq	_ZSt4cout(%rip), %rdi
	movq	%rax, %rsi
.LEHB61:
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
	movq	%rax, %rdi
	movl	$10, %esi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
.LEHE61:
	call	__cxa_end_catch@PLT
	jmp	.L674
.L650:
	movq	%r15, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	2280(%rsp), %rax
	subq	%fs:40, %rax
	je	.L685
.L793:
	call	__stack_chk_fail@PLT
.L726:
	endbr64
	movq	%rax, %rbx
	call	__cxa_end_catch@PLT
	jmp	.L670
.L642:
	cmpl	$0, (%rbx)
	je	.L814
.L643:
	movq	%rax, %rbx
.L644:
	movq	56(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
.L667:
	movq	%rbp, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	jmp	.L664
.L666:
	movq	%r12, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	jmp	.L644
.L665:
	movq	%r12, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	jmp	.L664
.L676:
	movq	56(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
.L677:
	cmpq	$2, %rbp
	jne	.L670
	movq	%rbx, %rdi
	call	__cxa_begin_catch@PLT
	movq	%rax, %rdi
	movq	(%rax), %rax
	call	*16(%rax)
	leaq	_ZSt4cout(%rip), %rdi
	movq	%rax, %rsi
.LEHB62:
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
	movq	%rax, %rdi
	movl	$10, %esi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
.LEHE62:
	call	__cxa_end_catch@PLT
	jmp	.L647
.L659:
	movq	%r13, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	jmp	.L660
.L654:
	movq	%r15, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	jmp	.L653
.L661:
	movq	%r12, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	jmp	.L662
.L729:
	endbr64
	movq	%rax, %rbx
	call	__cxa_end_catch@PLT
	jmp	.L670
.L814:
	movl	100(%rsp), %ecx
	movl	%ecx, (%rbx)
	jmp	.L643
.L657:
	movq	%r15, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
.L658:
	movq	%r13, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	jmp	.L616
.L652:
	movq	%r15, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	jmp	.L653
.L655:
	movq	%r15, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	jmp	.L658
	.cfi_endproc
.LFE5129:
	.section	.gcc_except_table
	.align 4
.LLSDAC5129:
	.byte	0xff
	.byte	0x9b
	.uleb128 .LLSDATTC5129-.LLSDATTDC5129
.LLSDATTDC5129:
	.byte	0x1
	.uleb128 .LLSDACSEC5129-.LLSDACSBC5129
.LLSDACSBC5129:
	.uleb128 .LEHB60-.LCOLDB65
	.uleb128 .LEHE60-.LEHB60
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB61-.LCOLDB65
	.uleb128 .LEHE61-.LEHB61
	.uleb128 .L726-.LCOLDB65
	.uleb128 0
	.uleb128 .LEHB62-.LCOLDB65
	.uleb128 .LEHE62-.LEHB62
	.uleb128 .L729-.LCOLDB65
	.uleb128 0
.LLSDACSEC5129:
	.byte	0
	.byte	0
	.byte	0x1
	.byte	0x7d
	.byte	0x2
	.byte	0x7b
	.align 4
	.long	DW.ref._ZTISt12out_of_range-.
	.long	DW.ref._ZTISt16invalid_argument-.
.LLSDATTC5129:
	.section	.text.unlikely
	.section	.text.startup
	.size	main, .-main
	.section	.text.unlikely
	.size	main.cold, .-main.cold
.LCOLDE65:
	.section	.text.startup
.LHOTE65:
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC4:
	.long	-266631570
	.long	1074340345
	.align 8
.LC5:
	.long	1431655765
	.long	1071994197
	.align 8
.LC6:
	.long	-927712936
	.long	1086856406
	.align 8
.LC7:
	.long	630506365
	.long	1420970413
	.align 8
.LC8:
	.long	-1610612736
	.long	1069128089
	.align 8
.LC10:
	.long	3
	.long	4
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC16:
	.long	5
	.long	1
	.long	3
	.long	1
	.set	.LC21,.LC16+8
	.section	.rodata.cst8
	.align 8
.LC22:
	.long	0
	.long	1074003968
	.align 8
.LC39:
	.long	0
	.long	1074528256
	.section	.rodata.cst16
	.align 16
.LC41:
	.long	0
	.long	1072693248
	.long	0
	.long	1073741824
	.section	.rodata.cst8
	.align 8
.LC46:
	.long	-1
	.long	2146435071
	.set	.LC47,.LC41
	.align 8
.LC49:
	.long	0
	.long	-2147483648
	.section	.rodata.cst16
	.align 16
.LC51:
	.quad	3688503277381496880
	.quad	3976738051646829616
	.align 16
.LC52:
	.quad	3544667369688283184
	.quad	3832902143785906737
	.align 16
.LC53:
	.quad	4121136918051239473
	.quad	3689066235924983858
	.align 16
.LC54:
	.quad	3977301010190316594
	.quad	3545230328231770162
	.align 16
.LC55:
	.quad	3833465102329393715
	.quad	4121699876594726451
	.align 16
.LC56:
	.quad	3689629194468470836
	.quad	3977863968733803572
	.align 16
.LC57:
	.quad	3545793286775257140
	.quad	3834028060872880693
	.align 16
.LC58:
	.quad	4122262835138213429
	.quad	3690192153011957814
	.align 16
.LC59:
	.quad	3978426927277290550
	.quad	3546356245318744118
	.align 16
.LC60:
	.quad	3834591019416367671
	.quad	4122825793681700407
	.align 16
.LC61:
	.quad	3690755111555444792
	.quad	3978989885820777528
	.align 16
.LC62:
	.quad	3546919203862231096
	.quad	3835153977959854649
	.align 16
.LC63:
	.quad	4122263930388298034
	.quad	16106987313379638
	.section	.data.rel.ro.local,"aw"
	.align 8
.LC64:
	.quad	.LC14
	.hidden	DW.ref._ZTISt12out_of_range
	.weak	DW.ref._ZTISt12out_of_range
	.section	.data.rel.local.DW.ref._ZTISt12out_of_range,"awG",@progbits,DW.ref._ZTISt12out_of_range,comdat
	.align 8
	.type	DW.ref._ZTISt12out_of_range, @object
	.size	DW.ref._ZTISt12out_of_range, 8
DW.ref._ZTISt12out_of_range:
	.quad	_ZTISt12out_of_range
	.hidden	DW.ref._ZTISt16invalid_argument
	.weak	DW.ref._ZTISt16invalid_argument
	.section	.data.rel.local.DW.ref._ZTISt16invalid_argument,"awG",@progbits,DW.ref._ZTISt16invalid_argument,comdat
	.align 8
	.type	DW.ref._ZTISt16invalid_argument, @object
	.size	DW.ref._ZTISt16invalid_argument, 8
DW.ref._ZTISt16invalid_argument:
	.quad	_ZTISt16invalid_argument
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
