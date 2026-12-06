	.file	"older_folders.cpp"
	.text
#APP
	.globl _ZSt21ios_base_library_initv
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"basic_string::_S_create"
#NO_APP
	.text
	.align 2
	.p2align 4
	.type	_ZNSs4_Rep9_S_createEmmRKSaIcE.isra.0, @function
_ZNSs4_Rep9_S_createEmmRKSaIcE.isra.0:
.LFB15337:
	.cfi_startproc
	movabsq	$4611686018427387897, %rax
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	cmpq	%rdi, %rax
	jb	.L14
	movq	%rdi, %rbx
	cmpq	%rdi, %rsi
	jnb	.L12
	leaq	(%rsi,%rsi), %rax
	cmpq	%rax, %rdi
	cmovb	%rax, %rbx
	leaq	57(%rbx), %rax
	cmpq	$4096, %rax
	jbe	.L12
	cmpq	%rbx, %rsi
	jnb	.L12
	andl	$4095, %eax
	addq	$4096, %rbx
	subq	%rax, %rbx
	movabsq	$4611686018427387897, %rax
	cmpq	%rax, %rbx
	cmova	%rax, %rbx
.L12:
	leaq	25(%rbx), %rdi
	call	_Znwm@PLT
	movq	%rbx, 8(%rax)
	movl	$0, 16(%rax)
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L14:
	.cfi_restore_state
	leaq	.LC0(%rip), %rdi
	call	_ZSt20__throw_length_errorPKc@PLT
	.cfi_endproc
.LFE15337:
	.size	_ZNSs4_Rep9_S_createEmmRKSaIcE.isra.0, .-_ZNSs4_Rep9_S_createEmmRKSaIcE.isra.0
	.section	.text.unlikely,"ax",@progbits
	.align 2
	.type	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0, @function
_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0:
.LFB15339:
	.cfi_startproc
	leaq	_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %rax
	cmpq	%rax, %rdi
	je	.L15
	cmpb	$0, __libc_single_threaded(%rip)
	je	.L18
	movl	16(%rdi), %eax
	leal	-1(%rax), %edx
	movl	%edx, 16(%rdi)
	jmp	.L19
.L18:
	orl	$-1, %eax
	lock xaddl	%eax, 16(%rdi)
.L19:
	testl	%eax, %eax
	jg	.L15
	movq	8(%rdi), %rax
	leaq	25(%rax), %rsi
	jmp	_ZdlPvm@PLT
.L15:
	ret
	.cfi_endproc
.LFE15339:
	.size	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0, .-_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0
	.text
	.align 2
	.p2align 4
	.type	_ZNSs12_S_constructIPKcEEPcT_S3_RKSaIcESt20forward_iterator_tag.part.0.isra.0, @function
_ZNSs12_S_constructIPKcEEPcT_S3_RKSaIcESt20forward_iterator_tag.part.0.isra.0:
.LFB15342:
	.cfi_startproc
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
	movq	%rsi, %rbx
	xorl	%esi, %esi
	subq	%rdi, %rbx
	movq	%rbx, %rdi
	call	_ZNSs4_Rep9_S_createEmmRKSaIcE.isra.0
	movq	%rax, %rbp
	leaq	24(%rax), %rcx
	cmpq	$1, %rbx
	je	.L29
	testq	%rbx, %rbx
	jne	.L30
.L23:
	leaq	_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %rax
	cmpq	%rax, %rbp
	jne	.L31
.L21:
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movq	%rcx, %rax
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L30:
	.cfi_restore_state
	movq	%rcx, %rdi
	movq	%rbx, %rdx
	movq	%r12, %rsi
	call	memcpy@PLT
	movq	%rax, %rcx
	leaq	_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %rax
	cmpq	%rax, %rbp
	je	.L21
.L31:
	movl	$0, 16(%rbp)
	movq	%rcx, %rax
	movq	%rbx, 0(%rbp)
	movb	$0, 24(%rbp,%rbx)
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
.L29:
	.cfi_restore_state
	movzbl	(%r12), %eax
	movb	%al, 24(%rbp)
	jmp	.L23
	.cfi_endproc
.LFE15342:
	.size	_ZNSs12_S_constructIPKcEEPcT_S3_RKSaIcESt20forward_iterator_tag.part.0.isra.0, .-_ZNSs12_S_constructIPKcEEPcT_S3_RKSaIcESt20forward_iterator_tag.part.0.isra.0
	.align 2
	.p2align 4
	.type	_ZNSs4_Rep8_M_cloneERKSaIcEm.isra.0, @function
_ZNSs4_Rep8_M_cloneERKSaIcEm.isra.0:
.LFB15344:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	movq	%rdi, %rbx
	movq	%rsi, %rdi
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	movq	8(%rbx), %rsi
	addq	(%rbx), %rdi
	call	_ZNSs4_Rep9_S_createEmmRKSaIcE.isra.0
	movq	(%rbx), %rdx
	movq	%rax, %rbp
	leaq	24(%rax), %rcx
	testq	%rdx, %rdx
	je	.L34
	cmpq	$1, %rdx
	je	.L38
	movq	%rcx, %rdi
	leaq	24(%rbx), %rsi
	call	memcpy@PLT
	movq	(%rbx), %rdx
	movq	%rax, %rcx
.L34:
	leaq	_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %rax
	cmpq	%rax, %rbp
	jne	.L39
.L32:
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movq	%rcx, %rax
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L38:
	.cfi_restore_state
	movzbl	24(%rbx), %eax
	movb	%al, 24(%rbp)
	leaq	_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %rax
	movq	(%rbx), %rdx
	cmpq	%rax, %rbp
	je	.L32
.L39:
	movl	$0, 16(%rbp)
	movq	%rcx, %rax
	movq	%rdx, 0(%rbp)
	movb	$0, 24(%rbp,%rdx)
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE15344:
	.size	_ZNSs4_Rep8_M_cloneERKSaIcEm.isra.0, .-_ZNSs4_Rep8_M_cloneERKSaIcEm.isra.0
	.align 2
	.p2align 4
	.type	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE.isra.0, @function
_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE.isra.0:
.LFB15345:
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
	leaq	_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %r12
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$56, %rsp
	.cfi_def_cfa_offset 112
	movq	%rdi, 32(%rsp)
	testq	%rdi, %rdi
	je	.L40
.L103:
	movq	32(%rsp), %rax
	movq	24(%rax), %rax
	movq	%rax, 8(%rsp)
	testq	%rax, %rax
	je	.L42
.L97:
	movq	8(%rsp), %rax
	movq	24(%rax), %rax
	movq	%rax, 16(%rsp)
	testq	%rax, %rax
	je	.L43
.L91:
	movq	16(%rsp), %rax
	movq	24(%rax), %rax
	movq	%rax, 24(%rsp)
	testq	%rax, %rax
	je	.L44
.L85:
	movq	24(%rsp), %rax
	movq	24(%rax), %rbx
	testq	%rbx, %rbx
	je	.L45
.L79:
	movq	24(%rbx), %rbp
	testq	%rbp, %rbp
	je	.L46
.L73:
	movq	24(%rbp), %r13
	testq	%r13, %r13
	je	.L47
.L67:
	movq	24(%r13), %r15
	testq	%r15, %r15
	je	.L48
.L61:
	movq	24(%r15), %r14
	testq	%r14, %r14
	je	.L49
.L55:
	movq	24(%r14), %rdi
	call	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE.isra.0
	movq	%r14, %rax
	movq	%r14, 40(%rsp)
	movq	16(%r14), %r14
	movq	32(%rax), %rcx
	leaq	-24(%rcx), %rdi
	cmpq	%r12, %rdi
	jne	.L141
	.p2align 4,,10
	.p2align 3
.L51:
	movq	40(%rsp), %rdi
	movl	$40, %esi
	call	_ZdlPvm@PLT
	testq	%r14, %r14
	jne	.L55
.L49:
	movq	32(%r15), %rax
	movq	16(%r15), %r14
	leaq	-24(%rax), %rdi
	cmpq	%r12, %rdi
	jne	.L142
.L57:
	movl	$40, %esi
	movq	%r15, %rdi
	call	_ZdlPvm@PLT
	testq	%r14, %r14
	je	.L48
	movq	%r14, %r15
	jmp	.L61
.L46:
	movq	32(%rbx), %rax
	movq	16(%rbx), %rbp
	leaq	-24(%rax), %rdi
	cmpq	%r12, %rdi
	jne	.L143
.L75:
	movl	$40, %esi
	movq	%rbx, %rdi
	call	_ZdlPvm@PLT
	testq	%rbp, %rbp
	je	.L45
	movq	%rbp, %rbx
	jmp	.L79
	.p2align 4,,10
	.p2align 3
.L47:
	movq	32(%rbp), %rax
	movq	16(%rbp), %r13
	leaq	-24(%rax), %rdi
	cmpq	%r12, %rdi
	jne	.L144
.L69:
	movl	$40, %esi
	movq	%rbp, %rdi
	call	_ZdlPvm@PLT
	testq	%r13, %r13
	je	.L46
	movq	%r13, %rbp
	jmp	.L73
.L144:
	cmpb	$0, __libc_single_threaded(%rip)
	je	.L70
	movl	-8(%rax), %edx
	leal	-1(%rdx), %ecx
	movl	%ecx, -8(%rax)
.L71:
	testl	%edx, %edx
	jg	.L69
	movq	-16(%rax), %rsi
	addq	$25, %rsi
	call	_ZdlPvm@PLT
	jmp	.L69
	.p2align 4,,10
	.p2align 3
.L142:
	cmpb	$0, __libc_single_threaded(%rip)
	je	.L58
	movl	-8(%rax), %ecx
	leal	-1(%rcx), %esi
	movl	%esi, -8(%rax)
.L59:
	testl	%ecx, %ecx
	jg	.L57
	movq	-16(%rax), %rsi
	addq	$25, %rsi
	call	_ZdlPvm@PLT
	jmp	.L57
.L58:
	movl	$-1, %ecx
	lock xaddl	%ecx, -8(%rax)
	jmp	.L59
.L45:
	movq	24(%rsp), %rax
	movq	16(%rax), %rbx
	movq	32(%rax), %rax
	leaq	-24(%rax), %rdi
	cmpq	%r12, %rdi
	jne	.L145
.L81:
	movq	24(%rsp), %rdi
	movl	$40, %esi
	call	_ZdlPvm@PLT
	testq	%rbx, %rbx
	je	.L44
	movq	%rbx, 24(%rsp)
	jmp	.L85
.L141:
	cmpb	$0, __libc_single_threaded(%rip)
	je	.L52
	movl	-8(%rcx), %esi
	leal	-1(%rsi), %r8d
	movl	%r8d, -8(%rcx)
.L53:
	testl	%esi, %esi
	jg	.L51
	movq	-16(%rcx), %rsi
	addq	$25, %rsi
	call	_ZdlPvm@PLT
	jmp	.L51
.L70:
	movl	$-1, %edx
	lock xaddl	%edx, -8(%rax)
	jmp	.L71
	.p2align 4,,10
	.p2align 3
.L48:
	movq	32(%r13), %rax
	movq	16(%r13), %r14
	leaq	-24(%rax), %rdi
	cmpq	%r12, %rdi
	jne	.L146
.L63:
	movl	$40, %esi
	movq	%r13, %rdi
	call	_ZdlPvm@PLT
	testq	%r14, %r14
	je	.L47
	movq	%r14, %r13
	jmp	.L67
.L146:
	cmpb	$0, __libc_single_threaded(%rip)
	je	.L64
	movl	-8(%rax), %edx
	leal	-1(%rdx), %ecx
	movl	%ecx, -8(%rax)
.L65:
	testl	%edx, %edx
	jg	.L63
	movq	-16(%rax), %rsi
	addq	$25, %rsi
	call	_ZdlPvm@PLT
	jmp	.L63
.L64:
	movl	$-1, %edx
	lock xaddl	%edx, -8(%rax)
	jmp	.L65
.L143:
	cmpb	$0, __libc_single_threaded(%rip)
	je	.L76
	movl	-8(%rax), %edx
	leal	-1(%rdx), %ecx
	movl	%ecx, -8(%rax)
.L77:
	testl	%edx, %edx
	jg	.L75
	movq	-16(%rax), %rsi
	addq	$25, %rsi
	call	_ZdlPvm@PLT
	jmp	.L75
.L44:
	movq	16(%rsp), %rax
	movq	16(%rax), %rbx
	movq	32(%rax), %rax
	leaq	-24(%rax), %rdi
	cmpq	%r12, %rdi
	jne	.L147
.L87:
	movq	16(%rsp), %rdi
	movl	$40, %esi
	call	_ZdlPvm@PLT
	testq	%rbx, %rbx
	je	.L43
	movq	%rbx, 16(%rsp)
	jmp	.L91
.L76:
	movl	$-1, %edx
	lock xaddl	%edx, -8(%rax)
	jmp	.L77
	.p2align 4,,10
	.p2align 3
.L52:
	movl	$-1, %esi
	lock xaddl	%esi, -8(%rcx)
	jmp	.L53
.L43:
	movq	8(%rsp), %rax
	movq	16(%rax), %rbx
	movq	32(%rax), %rax
	leaq	-24(%rax), %rdi
	cmpq	%r12, %rdi
	jne	.L148
.L93:
	movq	8(%rsp), %rdi
	movl	$40, %esi
	call	_ZdlPvm@PLT
	testq	%rbx, %rbx
	je	.L42
	movq	%rbx, 8(%rsp)
	jmp	.L97
.L145:
	cmpb	$0, __libc_single_threaded(%rip)
	je	.L82
	movl	-8(%rax), %edx
	leal	-1(%rdx), %ecx
	movl	%ecx, -8(%rax)
.L83:
	testl	%edx, %edx
	jg	.L81
	movq	-16(%rax), %rsi
	addq	$25, %rsi
	call	_ZdlPvm@PLT
	jmp	.L81
.L147:
	cmpb	$0, __libc_single_threaded(%rip)
	je	.L88
	movl	-8(%rax), %edx
	leal	-1(%rdx), %ecx
	movl	%ecx, -8(%rax)
.L89:
	testl	%edx, %edx
	jg	.L87
	movq	-16(%rax), %rsi
	addq	$25, %rsi
	call	_ZdlPvm@PLT
	jmp	.L87
.L42:
	movq	32(%rsp), %rax
	movq	16(%rax), %rbx
	movq	32(%rax), %rax
	leaq	-24(%rax), %rdi
	cmpq	%r12, %rdi
	jne	.L149
.L99:
	movq	32(%rsp), %rdi
	movl	$40, %esi
	call	_ZdlPvm@PLT
	testq	%rbx, %rbx
	je	.L40
	movq	%rbx, 32(%rsp)
	jmp	.L103
.L88:
	movl	$-1, %edx
	lock xaddl	%edx, -8(%rax)
	jmp	.L89
.L40:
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
.L148:
	.cfi_restore_state
	cmpb	$0, __libc_single_threaded(%rip)
	je	.L94
	movl	-8(%rax), %edx
	leal	-1(%rdx), %ecx
	movl	%ecx, -8(%rax)
.L95:
	testl	%edx, %edx
	jg	.L93
	movq	-16(%rax), %rsi
	addq	$25, %rsi
	call	_ZdlPvm@PLT
	jmp	.L93
	.p2align 4,,10
	.p2align 3
.L82:
	movl	$-1, %edx
	lock xaddl	%edx, -8(%rax)
	jmp	.L83
.L149:
	cmpb	$0, __libc_single_threaded(%rip)
	je	.L100
	movl	-8(%rax), %edx
	leal	-1(%rdx), %ecx
	movl	%ecx, -8(%rax)
.L101:
	testl	%edx, %edx
	jg	.L99
	movq	-16(%rax), %rsi
	addq	$25, %rsi
	call	_ZdlPvm@PLT
	jmp	.L99
.L94:
	movl	$-1, %edx
	lock xaddl	%edx, -8(%rax)
	jmp	.L95
.L100:
	movl	$-1, %edx
	lock xaddl	%edx, -8(%rax)
	jmp	.L101
	.cfi_endproc
.LFE15345:
	.size	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE.isra.0, .-_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE.isra.0
	.section	.text._ZNSt10filesystem4pathD2Ev,"axG",@progbits,_ZNSt10filesystem4pathD5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt10filesystem4pathD2Ev
	.type	_ZNSt10filesystem4pathD2Ev, @function
_ZNSt10filesystem4pathD2Ev:
.LFB11756:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movq	8(%rdi), %rsi
	movq	%rdi, %rbx
	testq	%rsi, %rsi
	je	.L151
	leaq	8(%rdi), %rdi
	call	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE@PLT
.L151:
	movq	(%rbx), %rax
	leaq	_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %rdx
	leaq	-24(%rax), %rdi
	cmpq	%rdx, %rdi
	jne	.L161
.L150:
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L161:
	.cfi_restore_state
	cmpb	$0, __libc_single_threaded(%rip)
	je	.L154
	movl	-8(%rax), %edx
	leal	-1(%rdx), %ecx
	movl	%ecx, -8(%rax)
.L155:
	testl	%edx, %edx
	jg	.L150
	movq	-16(%rax), %rsi
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	addq	$25, %rsi
	jmp	_ZdlPvm@PLT
	.p2align 4,,10
	.p2align 3
.L154:
	.cfi_restore_state
	movl	$-1, %edx
	lock xaddl	%edx, -8(%rax)
	jmp	.L155
	.cfi_endproc
.LFE11756:
	.size	_ZNSt10filesystem4pathD2Ev, .-_ZNSt10filesystem4pathD2Ev
	.weak	_ZNSt10filesystem4pathD1Ev
	.set	_ZNSt10filesystem4pathD1Ev,_ZNSt10filesystem4pathD2Ev
	.section	.text._ZNSt10filesystemdvERKNS_4pathES2_,"axG",@progbits,_ZNSt10filesystemdvERKNS_4pathES2_,comdat
	.p2align 4
	.weak	_ZNSt10filesystemdvERKNS_4pathES2_
	.type	_ZNSt10filesystemdvERKNS_4pathES2_, @function
_ZNSt10filesystemdvERKNS_4pathES2_:
.LFB11799:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA11799
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rdx, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rsi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movq	(%rsi), %rax
	movq	%rdi, %rbx
	movl	-8(%rax), %edx
	leaq	-24(%rax), %rdi
	testl	%edx, %edx
	js	.L163
	leaq	_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %rdx
	cmpq	%rdx, %rdi
	jne	.L175
.L166:
	movq	%rax, (%rbx)
	leaq	8(%rbp), %rsi
	leaq	8(%rbx), %rdi
.LEHB0:
	call	_ZNSt10filesystem4path5_ListC1ERKS1_@PLT
.LEHE0:
	movq	%r12, %rsi
	movq	%rbx, %rdi
.LEHB1:
	call	_ZNSt10filesystem4pathdVERKS0_@PLT
.LEHE1:
	movq	%rbx, %rax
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
.L163:
	.cfi_restore_state
	xorl	%esi, %esi
.LEHB2:
	call	_ZNSs4_Rep8_M_cloneERKSaIcEm.isra.0
	jmp	.L166
	.p2align 4,,10
	.p2align 3
.L175:
	cmpb	$0, __libc_single_threaded(%rip)
	je	.L165
	addl	$1, -8(%rax)
	jmp	.L166
	.p2align 4,,10
	.p2align 3
.L165:
	leaq	-8(%rax), %rcx
	lock addl	$1, (%rcx)
	jmp	.L166
.L170:
	endbr64
	movq	%rax, %rbp
	jmp	.L169
.L171:
	endbr64
	movq	%rax, %rbp
	jmp	.L168
.L169:
	movq	%rbx, %rdi
	call	_ZNSt10filesystem4pathD1Ev
	movq	%rbp, %rdi
	call	_Unwind_Resume@PLT
.L168:
	movq	(%rbx), %rdi
	subq	$24, %rdi
	call	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0
	movq	%rbp, %rdi
	call	_Unwind_Resume@PLT
.LEHE2:
	.cfi_endproc
.LFE11799:
	.globl	__gxx_personality_v0
	.section	.gcc_except_table._ZNSt10filesystemdvERKNS_4pathES2_,"aG",@progbits,_ZNSt10filesystemdvERKNS_4pathES2_,comdat
.LLSDA11799:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE11799-.LLSDACSB11799
.LLSDACSB11799:
	.uleb128 .LEHB0-.LFB11799
	.uleb128 .LEHE0-.LEHB0
	.uleb128 .L171-.LFB11799
	.uleb128 0
	.uleb128 .LEHB1-.LFB11799
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L170-.LFB11799
	.uleb128 0
	.uleb128 .LEHB2-.LFB11799
	.uleb128 .LEHE2-.LEHB2
	.uleb128 0
	.uleb128 0
.LLSDACSE11799:
	.section	.text._ZNSt10filesystemdvERKNS_4pathES2_,"axG",@progbits,_ZNSt10filesystemdvERKNS_4pathES2_,comdat
	.size	_ZNSt10filesystemdvERKNS_4pathES2_, .-_ZNSt10filesystemdvERKNS_4pathES2_
	.section	.text._ZNSt10unique_ptrINSt10filesystem4path5_List5_ImplENS2_13_Impl_deleterEED2Ev,"axG",@progbits,_ZNSt10unique_ptrINSt10filesystem4path5_List5_ImplENS2_13_Impl_deleterEED5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt10unique_ptrINSt10filesystem4path5_List5_ImplENS2_13_Impl_deleterEED2Ev
	.type	_ZNSt10unique_ptrINSt10filesystem4path5_List5_ImplENS2_13_Impl_deleterEED2Ev, @function
_ZNSt10unique_ptrINSt10filesystem4path5_List5_ImplENS2_13_Impl_deleterEED2Ev:
.LFB12968:
	.cfi_startproc
	endbr64
	movq	(%rdi), %rsi
	testq	%rsi, %rsi
	je	.L176
	jmp	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE@PLT
	.p2align 4,,10
	.p2align 3
.L176:
	ret
	.cfi_endproc
.LFE12968:
	.size	_ZNSt10unique_ptrINSt10filesystem4path5_List5_ImplENS2_13_Impl_deleterEED2Ev, .-_ZNSt10unique_ptrINSt10filesystem4path5_List5_ImplENS2_13_Impl_deleterEED2Ev
	.weak	_ZNSt10unique_ptrINSt10filesystem4path5_List5_ImplENS2_13_Impl_deleterEED1Ev
	.set	_ZNSt10unique_ptrINSt10filesystem4path5_List5_ImplENS2_13_Impl_deleterEED1Ev,_ZNSt10unique_ptrINSt10filesystem4path5_List5_ImplENS2_13_Impl_deleterEED2Ev
	.section	.rodata._ZNKSt10filesystem4path9extensionEv.str1.1,"aMS",@progbits,1
.LC1:
	.string	"basic_string::substr"
	.section	.rodata._ZNKSt10filesystem4path9extensionEv.str1.8,"aMS",@progbits,1
	.align 8
.LC2:
	.string	"%s: __pos (which is %zu) > this->size() (which is %zu)"
	.section	.text._ZNKSt10filesystem4path9extensionEv,"axG",@progbits,_ZNKSt10filesystem4path9extensionEv,comdat
	.align 2
	.p2align 4
	.weak	_ZNKSt10filesystem4path9extensionEv
	.type	_ZNKSt10filesystem4path9extensionEv, @function
_ZNKSt10filesystem4path9extensionEv:
.LFB11868:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA11868
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movq	%rdi, %rbx
	movq	%rsi, %rdi
	call	_ZNKSt10filesystem4path17_M_find_extensionEv@PLT
	testq	%rax, %rax
	je	.L179
	cmpq	$-1, %rdx
	je	.L179
	movq	(%rax), %rdi
	movq	-24(%rdi), %rsi
	cmpq	%rdx, %rsi
	jb	.L195
	addq	%rdi, %rsi
	addq	%rdx, %rdi
	leaq	24+_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %rax
	cmpq	%rdi, %rsi
	je	.L181
.LEHB3:
	call	_ZNSs12_S_constructIPKcEEPcT_S3_RKSaIcESt20forward_iterator_tag.part.0.isra.0
.LEHE3:
.L181:
	movq	%rax, (%rbx)
	leaq	8(%rbx), %rbp
	movq	%rbp, %rdi
.LEHB4:
	call	_ZNSt10filesystem4path5_ListC1Ev@PLT
.LEHE4:
	movq	%rbx, %rdi
.LEHB5:
	call	_ZNSt10filesystem4path14_M_split_cmptsEv@PLT
.LEHE5:
	movq	%rbx, %rax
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
.L179:
	.cfi_restore_state
	leaq	24+_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %rax
	leaq	8(%rbx), %rdi
	movq	%rax, (%rbx)
	call	_ZNSt10filesystem4path5_ListC1Ev@PLT
	movq	%rbx, %rax
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
.L195:
	.cfi_restore_state
	movq	%rsi, %rcx
	leaq	.LC2(%rip), %rdi
	xorl	%eax, %eax
	leaq	.LC1(%rip), %rsi
.LEHB6:
	call	_ZSt24__throw_out_of_range_fmtPKcz@PLT
.L186:
	endbr64
	movq	%rax, %r12
	jmp	.L184
.L187:
	endbr64
	movq	%rax, %r12
.L183:
	movq	%rbp, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem4path5_List5_ImplENS2_13_Impl_deleterEED1Ev
.L184:
	movq	(%rbx), %rdi
	subq	$24, %rdi
	call	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0
	leaq	_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %rdi
	call	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0
	movq	%r12, %rdi
	call	_Unwind_Resume@PLT
.LEHE6:
	.cfi_endproc
.LFE11868:
	.section	.gcc_except_table._ZNKSt10filesystem4path9extensionEv,"aG",@progbits,_ZNKSt10filesystem4path9extensionEv,comdat
.LLSDA11868:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE11868-.LLSDACSB11868
.LLSDACSB11868:
	.uleb128 .LEHB3-.LFB11868
	.uleb128 .LEHE3-.LEHB3
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB4-.LFB11868
	.uleb128 .LEHE4-.LEHB4
	.uleb128 .L186-.LFB11868
	.uleb128 0
	.uleb128 .LEHB5-.LFB11868
	.uleb128 .LEHE5-.LEHB5
	.uleb128 .L187-.LFB11868
	.uleb128 0
	.uleb128 .LEHB6-.LFB11868
	.uleb128 .LEHE6-.LEHB6
	.uleb128 0
	.uleb128 0
.LLSDACSE11868:
	.section	.text._ZNKSt10filesystem4path9extensionEv,"axG",@progbits,_ZNKSt10filesystem4path9extensionEv,comdat
	.size	_ZNKSt10filesystem4path9extensionEv, .-_ZNKSt10filesystem4path9extensionEv
	.section	.text._ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE,"axG",@progbits,_ZNSt10filesystem4pathC5IA2_cS0_EERKT_NS0_6formatE,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE
	.type	_ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE, @function
_ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE:
.LFB13042:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA13042
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rdi, %rbp
	movq	%rsi, %rdi
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movq	%rsi, %rbx
	call	strlen@PLT
	leaq	(%rbx,%rax), %rsi
	leaq	24+_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %rax
	cmpq	%rsi, %rbx
	je	.L197
	movq	%rbx, %rdi
.LEHB7:
	call	_ZNSs12_S_constructIPKcEEPcT_S3_RKSaIcESt20forward_iterator_tag.part.0.isra.0
.LEHE7:
.L197:
	movq	%rax, 0(%rbp)
	leaq	8(%rbp), %rbx
	movq	%rbx, %rdi
.LEHB8:
	call	_ZNSt10filesystem4path5_ListC1Ev@PLT
.LEHE8:
	movq	%rbp, %rdi
.LEHB9:
	call	_ZNSt10filesystem4path14_M_split_cmptsEv@PLT
.LEHE9:
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
.L201:
	.cfi_restore_state
	endbr64
	movq	%rax, %r12
	jmp	.L199
.L202:
	endbr64
	movq	%rax, %r12
.L198:
	movq	%rbx, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem4path5_List5_ImplENS2_13_Impl_deleterEED1Ev
.L199:
	movq	0(%rbp), %rdi
	subq	$24, %rdi
	call	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0
	movq	%r12, %rdi
.LEHB10:
	call	_Unwind_Resume@PLT
.LEHE10:
	.cfi_endproc
.LFE13042:
	.section	.gcc_except_table._ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE,"aG",@progbits,_ZNSt10filesystem4pathC5IA2_cS0_EERKT_NS0_6formatE,comdat
.LLSDA13042:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE13042-.LLSDACSB13042
.LLSDACSB13042:
	.uleb128 .LEHB7-.LFB13042
	.uleb128 .LEHE7-.LEHB7
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB8-.LFB13042
	.uleb128 .LEHE8-.LEHB8
	.uleb128 .L201-.LFB13042
	.uleb128 0
	.uleb128 .LEHB9-.LFB13042
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L202-.LFB13042
	.uleb128 0
	.uleb128 .LEHB10-.LFB13042
	.uleb128 .LEHE10-.LEHB10
	.uleb128 0
	.uleb128 0
.LLSDACSE13042:
	.section	.text._ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE,"axG",@progbits,_ZNSt10filesystem4pathC5IA2_cS0_EERKT_NS0_6formatE,comdat
	.size	_ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE, .-_ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE
	.weak	_ZNSt10filesystem4pathC1IA2_cS0_EERKT_NS0_6formatE
	.set	_ZNSt10filesystem4pathC1IA2_cS0_EERKT_NS0_6formatE,_ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE
	.section	.text._ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE,"axG",@progbits,_ZNSt10filesystem4pathC5IA8_cS0_EERKT_NS0_6formatE,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE
	.type	_ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE, @function
_ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE:
.LFB13092:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA13092
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rdi, %rbp
	movq	%rsi, %rdi
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movq	%rsi, %rbx
	call	strlen@PLT
	leaq	(%rbx,%rax), %rsi
	leaq	24+_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %rax
	cmpq	%rsi, %rbx
	je	.L207
	movq	%rbx, %rdi
.LEHB11:
	call	_ZNSs12_S_constructIPKcEEPcT_S3_RKSaIcESt20forward_iterator_tag.part.0.isra.0
.LEHE11:
.L207:
	movq	%rax, 0(%rbp)
	leaq	8(%rbp), %rbx
	movq	%rbx, %rdi
.LEHB12:
	call	_ZNSt10filesystem4path5_ListC1Ev@PLT
.LEHE12:
	movq	%rbp, %rdi
.LEHB13:
	call	_ZNSt10filesystem4path14_M_split_cmptsEv@PLT
.LEHE13:
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
.L211:
	.cfi_restore_state
	endbr64
	movq	%rax, %r12
	jmp	.L209
.L212:
	endbr64
	movq	%rax, %r12
.L208:
	movq	%rbx, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem4path5_List5_ImplENS2_13_Impl_deleterEED1Ev
.L209:
	movq	0(%rbp), %rdi
	subq	$24, %rdi
	call	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0
	movq	%r12, %rdi
.LEHB14:
	call	_Unwind_Resume@PLT
.LEHE14:
	.cfi_endproc
.LFE13092:
	.section	.gcc_except_table._ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE,"aG",@progbits,_ZNSt10filesystem4pathC5IA8_cS0_EERKT_NS0_6formatE,comdat
.LLSDA13092:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE13092-.LLSDACSB13092
.LLSDACSB13092:
	.uleb128 .LEHB11-.LFB13092
	.uleb128 .LEHE11-.LEHB11
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB12-.LFB13092
	.uleb128 .LEHE12-.LEHB12
	.uleb128 .L211-.LFB13092
	.uleb128 0
	.uleb128 .LEHB13-.LFB13092
	.uleb128 .LEHE13-.LEHB13
	.uleb128 .L212-.LFB13092
	.uleb128 0
	.uleb128 .LEHB14-.LFB13092
	.uleb128 .LEHE14-.LEHB14
	.uleb128 0
	.uleb128 0
.LLSDACSE13092:
	.section	.text._ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE,"axG",@progbits,_ZNSt10filesystem4pathC5IA8_cS0_EERKT_NS0_6formatE,comdat
	.size	_ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE, .-_ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE
	.weak	_ZNSt10filesystem4pathC1IA8_cS0_EERKT_NS0_6formatE
	.set	_ZNSt10filesystem4pathC1IA8_cS0_EERKT_NS0_6formatE,_ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE
	.section	.text._ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE15_M_add_ref_copyEv,"axG",@progbits,_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE15_M_add_ref_copyEv,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE15_M_add_ref_copyEv
	.type	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE15_M_add_ref_copyEv, @function
_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE15_M_add_ref_copyEv:
.LFB13636:
	.cfi_startproc
	endbr64
	cmpb	$0, __libc_single_threaded(%rip)
	je	.L217
	addl	$1, 8(%rdi)
	ret
	.p2align 4,,10
	.p2align 3
.L217:
	lock addl	$1, 8(%rdi)
	ret
	.cfi_endproc
.LFE13636:
	.size	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE15_M_add_ref_copyEv, .-_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE15_M_add_ref_copyEv
	.section	.text._ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE16_M_insert_uniqueISsEESt4pairISt17_Rb_tree_iteratorISsEbEOT_,"axG",@progbits,_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE16_M_insert_uniqueISsEESt4pairISt17_Rb_tree_iteratorISsEbEOT_,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE16_M_insert_uniqueISsEESt4pairISt17_Rb_tree_iteratorISsEbEOT_
	.type	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE16_M_insert_uniqueISsEESt4pairISt17_Rb_tree_iteratorISsEbEOT_, @function
_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE16_M_insert_uniqueISsEESt4pairISt17_Rb_tree_iteratorISsEbEOT_:
.LFB13637:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movq	%rdi, %rax
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	addq	$8, %rax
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
	movq	%rdi, 16(%rsp)
	movq	%rsi, 24(%rsp)
	movq	%rax, 8(%rsp)
	testq	%r15, %r15
	je	.L220
	movq	(%rsi), %rax
	movl	$2147483648, %r12d
	movq	%rax, (%rsp)
	movq	-24(%rax), %r14
	jmp	.L226
	.p2align 4,,10
	.p2align 3
.L261:
	movq	(%rsp), %rdi
	movq	%rbx, %rdx
	movq	%r13, %rsi
	call	memcmp@PLT
	testl	%eax, %eax
	je	.L221
.L222:
	testl	%eax, %eax
	js	.L224
.L223:
	movq	24(%r15), %rax
	xorl	%esi, %esi
	testq	%rax, %rax
	je	.L260
.L237:
	movq	%rax, %r15
.L226:
	movq	32(%r15), %r13
	movq	-24(%r13), %rbp
	cmpq	%rbp, %r14
	movq	%rbp, %rbx
	cmovbe	%r14, %rbx
	testq	%rbx, %rbx
	jne	.L261
.L221:
	movq	%r14, %rsi
	subq	%rbp, %rsi
	cmpq	%r12, %rsi
	jge	.L223
	movabsq	$-2147483649, %rax
	cmpq	%rax, %rsi
	jle	.L224
	movl	%esi, %eax
	testl	%esi, %esi
	je	.L223
	jmp	.L222
	.p2align 4,,10
	.p2align 3
.L224:
	movq	16(%r15), %rax
	movl	$1, %esi
	testq	%rax, %rax
	jne	.L237
.L260:
	movq	%r15, %r12
	testb	%sil, %sil
	jne	.L262
.L227:
	testq	%rbx, %rbx
	je	.L229
	movq	(%rsp), %rsi
	movq	%rbx, %rdx
	movq	%r13, %rdi
	call	memcmp@PLT
	testl	%eax, %eax
	jne	.L230
.L229:
	movq	%rbp, %rcx
	xorl	%esi, %esi
	subq	%r14, %rcx
	cmpq	$2147483647, %rcx
	jg	.L231
	cmpq	$-2147483648, %rcx
	jl	.L228
	movl	%ecx, %eax
	testl	%ecx, %ecx
	jne	.L230
.L231:
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	movq	%r15, %rax
	movzbl	%sil, %edx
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
.L230:
	.cfi_restore_state
	xorl	%esi, %esi
	testl	%eax, %eax
	jns	.L231
.L228:
	movq	8(%rsp), %rax
	movl	$1, %r13d
	cmpq	%rax, %r12
	jne	.L263
.L232:
	movl	$40, %edi
	call	_Znwm@PLT
	movq	24(%rsp), %rcx
	movq	%r12, %rdx
	movl	%r13d, %edi
	movq	%rax, %r15
	movq	(%rcx), %rax
	movq	%r15, %rsi
	movq	%rax, 32(%r15)
	leaq	24+_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %rax
	movq	%rax, (%rcx)
	movq	8(%rsp), %rcx
	call	_ZSt29_Rb_tree_insert_and_rebalancebPSt18_Rb_tree_node_baseS0_RS_@PLT
	movq	16(%rsp), %rax
	movl	$1, %esi
	addq	$1, 40(%rax)
	jmp	.L231
	.p2align 4,,10
	.p2align 3
.L262:
	movq	16(%rsp), %rax
	cmpq	%r15, 24(%rax)
	je	.L228
.L236:
	movq	%r15, %rdi
	movq	%r15, %r12
	call	_ZSt18_Rb_tree_decrementPSt18_Rb_tree_node_base@PLT
	movq	(%rsp), %rcx
	movq	32(%rax), %r13
	movq	%rax, %r15
	movq	-24(%rcx), %r14
	movq	-24(%r13), %rbp
	cmpq	%rbp, %r14
	movq	%rbp, %rbx
	cmovbe	%r14, %rbx
	jmp	.L227
	.p2align 4,,10
	.p2align 3
.L263:
	movq	32(%r12), %rsi
	movq	(%rsp), %rdi
	movq	-24(%rsi), %r15
	movq	-24(%rdi), %rcx
	movq	%r15, %rdx
	cmpq	%r15, %rcx
	cmovbe	%rcx, %rdx
	testq	%rdx, %rdx
	je	.L233
	movq	%rcx, (%rsp)
	call	memcmp@PLT
	movq	(%rsp), %rcx
	testl	%eax, %eax
	movl	%eax, %r13d
	jne	.L234
.L233:
	subq	%r15, %rcx
	xorl	%r13d, %r13d
	cmpq	$2147483647, %rcx
	jg	.L232
	cmpq	$-2147483648, %rcx
	jl	.L259
	movl	%ecx, %r13d
	testl	%ecx, %ecx
	je	.L232
.L234:
	shrl	$31, %r13d
	jmp	.L232
	.p2align 4,,10
	.p2align 3
.L220:
	movq	16(%rsp), %rcx
	movq	8(%rsp), %rax
	cmpq	24(%rcx), %rax
	je	.L246
	movq	%rax, %r15
	movq	24(%rsp), %rax
	movq	(%rax), %rax
	movq	%rax, (%rsp)
	jmp	.L236
.L246:
	movq	8(%rsp), %r12
.L259:
	movl	$1, %r13d
	jmp	.L232
	.cfi_endproc
.LFE13637:
	.size	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE16_M_insert_uniqueISsEESt4pairISt17_Rb_tree_iteratorISsEbEOT_, .-_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE16_M_insert_uniqueISsEESt4pairISt17_Rb_tree_iteratorISsEbEOT_
	.section	.text._ZNSs9_M_mutateEmmm,"axG",@progbits,_ZNSs9_M_mutateEmmm,comdat
	.align 2
	.p2align 4
	.weak	_ZNSs9_M_mutateEmmm
	.type	_ZNSs9_M_mutateEmmm, @function
_ZNSs9_M_mutateEmmm:
.LFB14040:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	movq	%rcx, %r14
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	subq	%rdx, %r14
	movq	%rcx, %r13
	leaq	(%rdx,%rsi), %rcx
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	movq	%rdi, %rbx
	subq	$24, %rsp
	.cfi_def_cfa_offset 80
	movq	(%rdi), %rbp
	movq	-24(%rbp), %rax
	movq	-16(%rbp), %rsi
	addq	%rax, %r14
	subq	%rcx, %rax
	movq	%rax, %r8
	cmpq	%r14, %rsi
	jb	.L265
	cmpb	$0, __libc_single_threaded(%rip)
	je	.L294
	movl	-8(%rbp), %eax
	testl	%eax, %eax
	jle	.L268
.L265:
	movq	%r14, %rdi
	movq	%rcx, 8(%rsp)
	movq	%r8, (%rsp)
	call	_ZNSs4_Rep9_S_createEmmRKSaIcE.isra.0
	testq	%r12, %r12
	movq	(%rsp), %r8
	movq	8(%rsp), %rcx
	movq	%rax, %r15
	leaq	24(%rax), %rbp
	je	.L270
	movq	(%rbx), %rsi
	leaq	24(%rax), %rbp
	cmpq	$1, %r12
	je	.L295
	movq	%r12, %rdx
	movq	%rbp, %rdi
	movq	%rcx, 8(%rsp)
	movq	%r8, (%rsp)
	call	memcpy@PLT
	movq	8(%rsp), %rcx
	movq	(%rsp), %r8
.L270:
	testq	%r8, %r8
	jne	.L296
.L276:
	movq	(%rbx), %rax
	leaq	_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %r12
	leaq	-24(%rax), %rdi
	cmpq	%r12, %rdi
	jne	.L297
.L279:
	movq	%rbp, (%rbx)
.L273:
	cmpq	%r12, %r15
	jne	.L298
.L264:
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
.L296:
	.cfi_restore_state
	leaq	24(%r12,%r13), %rdi
	addq	(%rbx), %rcx
	addq	%r15, %rdi
	cmpq	$1, %r8
	je	.L299
	movq	%r8, %rdx
	movq	%rcx, %rsi
	call	memcpy@PLT
	jmp	.L276
	.p2align 4,,10
	.p2align 3
.L267:
	movq	(%rdi), %rbp
.L268:
	testq	%r8, %r8
	je	.L293
	cmpq	%rdx, %r13
	je	.L293
	addq	%r12, %r13
	leaq	0(%rbp,%rcx), %rsi
	leaq	0(%rbp,%r13), %rdi
	cmpq	$1, %r8
	je	.L300
	movq	%r8, %rdx
	call	memmove@PLT
	movq	(%rbx), %rbp
.L293:
	leaq	-24(%rbp), %r15
	leaq	_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %r12
	cmpq	%r12, %r15
	je	.L264
.L298:
	movl	$0, -8(%rbp)
	movq	%r14, -24(%rbp)
	movb	$0, 0(%rbp,%r14)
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
.L294:
	.cfi_restore_state
	movl	-8(%rbp), %eax
	testl	%eax, %eax
	jle	.L267
	movq	(%rdi), %rax
	movq	-16(%rax), %rsi
	jmp	.L265
	.p2align 4,,10
	.p2align 3
.L299:
	movzbl	(%rcx), %eax
	movb	%al, (%rdi)
	jmp	.L276
	.p2align 4,,10
	.p2align 3
.L295:
	movzbl	(%rsi), %eax
	movb	%al, 24(%r15)
	testq	%r8, %r8
	je	.L276
	jmp	.L296
	.p2align 4,,10
	.p2align 3
.L297:
	cmpb	$0, __libc_single_threaded(%rip)
	je	.L280
	movl	-8(%rax), %edx
	leal	-1(%rdx), %ecx
	movl	%ecx, -8(%rax)
.L281:
	testl	%edx, %edx
	jg	.L279
	movq	-16(%rax), %rsi
	addq	$25, %rsi
	call	_ZdlPvm@PLT
	jmp	.L279
	.p2align 4,,10
	.p2align 3
.L300:
	movzbl	(%rsi), %eax
	leaq	_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %r12
	movb	%al, (%rdi)
	movq	(%rbx), %rbp
	leaq	-24(%rbp), %r15
	jmp	.L273
	.p2align 4,,10
	.p2align 3
.L280:
	movl	$-1, %edx
	lock xaddl	%edx, -8(%rax)
	jmp	.L281
	.cfi_endproc
.LFE14040:
	.size	_ZNSs9_M_mutateEmmm, .-_ZNSs9_M_mutateEmmm
	.section	.rodata._ZNSt8__detaillsIcSt11char_traitsIcERKSsEERSt13basic_ostreamIT_T0_ES9_RKNS_14_Quoted_stringIT1_S6_EE.isra.0.str1.1,"aMS",@progbits,1
.LC3:
	.string	"basic_string::replace"
	.section	.text._ZNSt8__detaillsIcSt11char_traitsIcERKSsEERSt13basic_ostreamIT_T0_ES9_RKNS_14_Quoted_stringIT1_S6_EE.isra.0,"axG",@progbits,_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE,comdat
	.p2align 4
	.type	_ZNSt8__detaillsIcSt11char_traitsIcERKSsEERSt13basic_ostreamIT_T0_ES9_RKNS_14_Quoted_stringIT1_S6_EE.isra.0, @function
_ZNSt8__detaillsIcSt11char_traitsIcERKSsEERSt13basic_ostreamIT_T0_ES9_RKNS_14_Quoted_stringIT1_S6_EE.isra.0:
.LFB15360:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA15360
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
	movq	%rsi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$440, %rsp
	.cfi_def_cfa_offset 496
	movq	.LC4(%rip), %xmm1
	movq	%rdi, 40(%rsp)
	leaq	152(%rsp), %rbx
	leaq	64(%rsp), %r13
	movhps	.LC5(%rip), %xmm1
	movq	%rbx, %rdi
	movq	%fs:40, %rax
	movq	%rax, 424(%rsp)
	xorl	%eax, %eax
	movq	%rbx, 32(%rsp)
	movaps	%xmm1, (%rsp)
	call	_ZNSt8ios_baseC2Ev@PLT
	leaq	16+_ZTVSt9basic_iosIcSt11char_traitsIcEE(%rip), %rax
	xorl	%ecx, %ecx
	xorl	%esi, %esi
	movq	%rax, 152(%rsp)
	pxor	%xmm0, %xmm0
	movq	8+_ZTTSt19basic_ostringstreamIcSt11char_traitsIcESaIcEE(%rip), %rax
	movw	%cx, 376(%rsp)
	movaps	%xmm0, 384(%rsp)
	movaps	%xmm0, 400(%rsp)
	movq	-24(%rax), %rdi
	movq	%rax, 64(%rsp)
	movq	16+_ZTTSt19basic_ostringstreamIcSt11char_traitsIcESaIcEE(%rip), %rax
	movq	$0, 368(%rsp)
	addq	%r13, %rdi
	movq	%rax, (%rdi)
.LEHB15:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E@PLT
.LEHE15:
	leaq	64+_ZTVSt19basic_ostringstreamIcSt11char_traitsIcESaIcEE(%rip), %rax
	movdqa	(%rsp), %xmm1
	pxor	%xmm0, %xmm0
	leaq	24+_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %r15
	movq	%rax, 152(%rsp)
	leaq	128(%rsp), %rax
	movq	%rax, %rdi
	movq	%rax, 24(%rsp)
	movaps	%xmm1, 64(%rsp)
	movaps	%xmm0, 80(%rsp)
	movaps	%xmm0, 96(%rsp)
	movaps	%xmm0, 112(%rsp)
	call	_ZNSt6localeC1Ev@PLT
	leaq	16+_ZTVSt15basic_stringbufIcSt11char_traitsIcESaIcEE(%rip), %rax
	movq	%rbx, %rdi
	leaq	72(%rsp), %rsi
	movq	%rax, 72(%rsp)
	movl	$16, 136(%rsp)
	movq	%r15, 144(%rsp)
.LEHB16:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E@PLT
.LEHE16:
	movq	64(%rsp), %rax
	movsbl	8(%r12), %esi
	movq	-24(%rax), %rax
	movb	%sil, 53(%rsp)
	cmpq	$0, 80(%rsp,%rax)
	je	.L311
	leaq	53(%rsp), %rsi
	movl	$1, %edx
	movq	%r13, %rdi
.LEHB17:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
.L312:
	movq	(%r12), %rax
	movq	(%rax), %rbp
	leaq	54(%rsp), %rax
	movq	%rax, (%rsp)
	movq	-24(%rbp), %r14
	addq	%rbp, %r14
	cmpq	%r14, %rbp
	jne	.L322
	jmp	.L323
	.p2align 4,,10
	.p2align 3
.L403:
	leaq	55(%rsp), %rsi
	movl	$1, %edx
	movq	%r13, %rdi
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	addq	$1, %rbp
	cmpq	%rbp, %r14
	je	.L323
.L322:
	movzbl	0(%rbp), %ebx
	movsbl	9(%r12), %esi
	cmpb	8(%r12), %bl
	je	.L316
	cmpb	%sil, %bl
	je	.L316
.L317:
	movq	64(%rsp), %rax
	movb	%bl, 55(%rsp)
	movq	-24(%rax), %rax
	cmpq	$0, 80(%rsp,%rax)
	jne	.L403
	movsbl	%bl, %esi
	movq	%r13, %rdi
	call	_ZNSo3putEc@PLT
	addq	$1, %rbp
	cmpq	%rbp, %r14
	jne	.L322
.L323:
	movsbl	8(%r12), %esi
	movq	64(%rsp), %rax
	movb	%sil, 56(%rsp)
	movq	-24(%rax), %rax
	cmpq	$0, 80(%rsp,%rax)
	je	.L404
	leaq	56(%rsp), %rsi
	movl	$1, %edx
	movq	%r13, %rdi
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
.LEHE17:
	movq	112(%rsp), %rax
	movq	%r15, 56(%rsp)
	testq	%rax, %rax
	je	.L325
.L409:
	movq	96(%rsp), %rdx
	movq	%rax, %rcx
	movq	104(%rsp), %r12
	cmpq	%rax, %rdx
	cmovnb	%rdx, %rax
	testq	%rdx, %rdx
	movabsq	$4611686018427387897, %rdx
	cmove	%rcx, %rax
	movq	%rax, %rbx
	subq	%r12, %rbx
	cmpq	%rbx, %rdx
	jb	.L405
	cmpq	%r15, %r12
	jnb	.L406
.L329:
	leaq	56(%rsp), %rdi
	movq	%rbx, %rcx
	xorl	%edx, %edx
	xorl	%esi, %esi
.LEHB18:
	call	_ZNSs9_M_mutateEmmm
.LEHE18:
	movq	56(%rsp), %rbp
	testq	%rbx, %rbx
	jne	.L334
.L401:
	leaq	-24(%rbp), %rbx
.L335:
	movq	.LC4(%rip), %xmm2
	movq	-24(%rbp), %rdx
	movq	%rbp, %rsi
	movq	40(%rsp), %rdi
	movhps	.LC6(%rip), %xmm2
	movaps	%xmm2, (%rsp)
.LEHB19:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
.LEHE19:
	leaq	_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %r12
	cmpq	%r12, %rbx
	jne	.L407
.L368:
	leaq	64+_ZTVSt19basic_ostringstreamIcSt11char_traitsIcESaIcEE(%rip), %rax
	movdqa	(%rsp), %xmm3
	movq	%rax, 152(%rsp)
	movq	144(%rsp), %rax
	movaps	%xmm3, 64(%rsp)
	leaq	-24(%rax), %rdi
	cmpq	%r12, %rdi
	jne	.L408
.L373:
	movq	24(%rsp), %rdi
	leaq	16+_ZTVSt15basic_streambufIcSt11char_traitsIcEE(%rip), %rax
	movq	%rax, 72(%rsp)
	call	_ZNSt6localeD1Ev@PLT
	movq	8+_ZTTSt19basic_ostringstreamIcSt11char_traitsIcESaIcEE(%rip), %rax
	movq	32(%rsp), %rdi
	movq	16+_ZTTSt19basic_ostringstreamIcSt11char_traitsIcESaIcEE(%rip), %rcx
	movq	%rax, 64(%rsp)
	movq	-24(%rax), %rax
	movq	%rcx, 64(%rsp,%rax)
	leaq	16+_ZTVSt9basic_iosIcSt11char_traitsIcEE(%rip), %rax
	movq	%rax, 152(%rsp)
	call	_ZNSt8ios_baseD2Ev@PLT
	movq	424(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L399
	addq	$440, %rsp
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
.L316:
	.cfi_restore_state
	movq	64(%rsp), %rax
	movb	%sil, 54(%rsp)
	movq	-24(%rax), %rax
	cmpq	$0, 80(%rsp,%rax)
	je	.L318
	movq	(%rsp), %rsi
	movl	$1, %edx
	movq	%r13, %rdi
.LEHB20:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	jmp	.L317
	.p2align 4,,10
	.p2align 3
.L318:
	movq	%r13, %rdi
	call	_ZNSo3putEc@PLT
	jmp	.L317
	.p2align 4,,10
	.p2align 3
.L404:
	movq	%r13, %rdi
	call	_ZNSo3putEc@PLT
	movq	112(%rsp), %rax
	movq	%r15, 56(%rsp)
	testq	%rax, %rax
	jne	.L409
.L325:
	movq	144(%rsp), %rbp
	cmpq	%r15, %rbp
	je	.L380
	movl	-8(%rbp), %eax
	leaq	-24(%rbp), %rbx
	leaq	-8(%rbp), %rdx
	testl	%eax, %eax
	js	.L355
	leaq	_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %r12
	cmpq	%r12, %rbx
	jne	.L410
.L360:
	movq	56(%rsp), %rax
	leaq	-24(%rax), %rdi
	cmpq	%r12, %rdi
	jne	.L411
.L359:
	movq	%rbp, 56(%rsp)
	jmp	.L335
	.p2align 4,,10
	.p2align 3
.L311:
	movq	%r13, %rdi
	call	_ZNSo3putEc@PLT
.LEHE20:
	jmp	.L312
	.p2align 4,,10
	.p2align 3
.L406:
	cmpq	%r12, %r15
	jb	.L329
	cmpb	$0, __libc_single_threaded(%rip)
	je	.L412
	movl	16+_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %edx
	testl	%edx, %edx
	jg	.L329
.L331:
	movq	56(%rsp), %rdx
	cmpq	%rax, %rdx
	jnb	.L413
	cmpq	%rdx, %r12
	jb	.L338
	subq	%rdx, %r12
	addq	%rbx, %r12
.L339:
	leaq	56(%rsp), %rdi
	movq	%rbx, %rcx
	xorl	%edx, %edx
	xorl	%esi, %esi
.LEHB21:
	call	_ZNSs9_M_mutateEmmm
	movq	56(%rsp), %rbp
	leaq	0(%rbp,%r12), %rsi
	cmpq	$1, %rbx
	je	.L414
	testq	%rbx, %rbx
	je	.L401
	movq	%rbx, %rdx
	movq	%rbp, %rdi
	call	memcpy@PLT
	jmp	.L401
	.p2align 4,,10
	.p2align 3
.L334:
	cmpq	$1, %rbx
	je	.L415
	movq	%rbx, %rdx
	movq	%r12, %rsi
	movq	%rbp, %rdi
	call	memcpy@PLT
	jmp	.L401
	.p2align 4,,10
	.p2align 3
.L380:
	leaq	_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %rbx
	jmp	.L335
	.p2align 4,,10
	.p2align 3
.L415:
	movzbl	(%r12), %eax
	movb	%al, 0(%rbp)
	jmp	.L401
	.p2align 4,,10
	.p2align 3
.L407:
	cmpb	$0, __libc_single_threaded(%rip)
	je	.L369
	movl	-8(%rbp), %eax
	leal	-1(%rax), %edx
	movl	%edx, -8(%rbp)
.L370:
	testl	%eax, %eax
	jg	.L368
	movq	-16(%rbp), %rsi
	movq	%rbx, %rdi
	addq	$25, %rsi
	call	_ZdlPvm@PLT
	jmp	.L368
	.p2align 4,,10
	.p2align 3
.L408:
	cmpb	$0, __libc_single_threaded(%rip)
	je	.L374
	movl	-8(%rax), %edx
	leal	-1(%rdx), %ecx
	movl	%ecx, -8(%rax)
.L375:
	testl	%edx, %edx
	jg	.L373
	movq	-16(%rax), %rsi
	addq	$25, %rsi
	call	_ZdlPvm@PLT
	jmp	.L373
.L412:
	movl	16+_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %edx
	testl	%edx, %edx
	jg	.L329
	jmp	.L331
.L355:
	xorl	%esi, %esi
	movq	%rbx, %rdi
	call	_ZNSs4_Rep8_M_cloneERKSaIcEm.isra.0
	movq	%rax, %rbp
	leaq	-24(%rax), %rbx
	leaq	_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %r12
	jmp	.L360
.L338:
	xorl	%esi, %esi
	movq	%rbx, %rdi
	call	_ZNSs4_Rep9_S_createEmmRKSaIcE.isra.0
.LEHE21:
	movq	%rax, %r14
	leaq	24(%rax), %rbp
	cmpq	$1, %rbx
	je	.L416
	testq	%rbx, %rbx
	jne	.L342
	leaq	_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %r12
	cmpq	%r12, %rax
	jne	.L343
	leaq	56(%rsp), %rdi
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	xorl	%esi, %esi
.LEHB22:
	call	_ZNSs9_M_mutateEmmm
.L344:
	cmpq	%r12, %r14
	jne	.L347
	movq	56(%rsp), %rbp
	jmp	.L401
.L374:
	movl	$-1, %edx
	lock xaddl	%edx, -8(%rax)
	jmp	.L375
.L369:
	movl	$-1, %eax
	lock xaddl	%eax, -8(%rbp)
	jmp	.L370
.L413:
	subq	%rdx, %r12
	jmp	.L339
.L414:
	movzbl	(%rsi), %eax
	movb	%al, 0(%rbp)
	jmp	.L401
.L411:
	cmpb	$0, __libc_single_threaded(%rip)
	je	.L361
.L358:
	movl	-8(%rax), %edx
	leal	-1(%rdx), %ecx
	movl	%ecx, -8(%rax)
.L362:
	testl	%edx, %edx
	jg	.L359
	movq	-16(%rax), %rsi
	addq	$25, %rsi
	call	_ZdlPvm@PLT
	jmp	.L359
.L343:
	movl	$0, 16(%r14)
	movq	%rbx, %rcx
	xorl	%edx, %edx
	xorl	%esi, %esi
	movq	%rbx, (%r14)
	leaq	56(%rsp), %rdi
	movb	$0, 24(%r14,%rbx)
	call	_ZNSs9_M_mutateEmmm
	testq	%rbx, %rbx
	je	.L344
.L345:
	movq	56(%rsp), %rdi
	cmpq	$1, %rbx
	je	.L417
	movq	%rbx, %rdx
	movq	%rbp, %rsi
	call	memcpy@PLT
	jmp	.L344
.L410:
	cmpb	$0, __libc_single_threaded(%rip)
	je	.L357
	movq	56(%rsp), %rax
	addl	$1, -8(%rbp)
	leaq	-24(%rax), %rdi
	cmpq	%r12, %rdi
	je	.L359
	jmp	.L358
	.p2align 4,,10
	.p2align 3
.L416:
	movzbl	(%r12), %eax
	movb	%al, 24(%r14)
.L341:
	leaq	_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %r12
	cmpq	%r12, %r14
	jne	.L343
	leaq	56(%rsp), %rdi
	movq	%rbx, %rcx
	xorl	%edx, %edx
	xorl	%esi, %esi
	call	_ZNSs9_M_mutateEmmm
.LEHE22:
	jmp	.L345
.L342:
	movq	%rbx, %rdx
	movq	%r12, %rsi
	movq	%rbp, %rdi
	call	memcpy@PLT
	jmp	.L341
.L417:
	movzbl	24(%r14), %eax
	movb	%al, (%rdi)
	jmp	.L344
.L361:
	movl	$-1, %edx
	lock xaddl	%edx, -8(%rax)
	jmp	.L362
.L357:
	lock addl	$1, (%rdx)
	jmp	.L360
.L347:
	cmpb	$0, __libc_single_threaded(%rip)
	je	.L350
	movl	16(%r14), %eax
	leal	-1(%rax), %edx
	movl	%edx, 16(%r14)
.L351:
	movq	56(%rsp), %rbp
	testl	%eax, %eax
	jg	.L401
	movq	8(%r14), %rax
	movq	%r14, %rdi
	leaq	25(%rax), %rsi
	call	_ZdlPvm@PLT
	jmp	.L401
.L350:
	orl	$-1, %eax
	lock xaddl	%eax, 16(%r14)
	jmp	.L351
.L353:
	movq	%r14, %rdi
	call	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0
.L354:
	movq	56(%rsp), %rax
	leaq	-24(%rax), %rdi
	call	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0
.L366:
	movq	%r13, %rdi
	call	_ZNSt19basic_ostringstreamIcSt11char_traitsIcESaIcEED1Ev@PLT
	movq	424(%rsp), %rax
	subq	%fs:40, %rax
	je	.L378
.L399:
	call	__stack_chk_fail@PLT
.L405:
	movq	424(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L399
	leaq	.LC3(%rip), %rdi
.LEHB23:
	call	_ZSt20__throw_length_errorPKc@PLT
.LEHE23:
.L384:
	endbr64
	movq	%rax, %rbx
	jmp	.L303
.L383:
	endbr64
	movq	%rax, %rbx
	jmp	.L309
.L303:
	leaq	16+_ZTVSt15basic_stringbufIcSt11char_traitsIcESaIcEE(%rip), %rax
	leaq	_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %rdx
	movq	%rax, 72(%rsp)
	movq	144(%rsp), %rax
	leaq	-24(%rax), %rdi
	cmpq	%rdx, %rdi
	je	.L305
	cmpb	$0, __libc_single_threaded(%rip)
	leaq	-8(%rax), %rcx
	je	.L306
	movl	-8(%rax), %edx
	leal	-1(%rdx), %ecx
	movl	%ecx, -8(%rax)
.L307:
	testl	%edx, %edx
	jg	.L305
	movq	-16(%rax), %rsi
	addq	$25, %rsi
	call	_ZdlPvm@PLT
.L305:
	movq	24(%rsp), %rdi
	leaq	16+_ZTVSt15basic_streambufIcSt11char_traitsIcEE(%rip), %rax
	movq	%rax, 72(%rsp)
	call	_ZNSt6localeD1Ev@PLT
	movq	8+_ZTTSt19basic_ostringstreamIcSt11char_traitsIcESaIcEE(%rip), %rax
	movq	16+_ZTTSt19basic_ostringstreamIcSt11char_traitsIcESaIcEE(%rip), %rcx
	movq	%rax, 64(%rsp)
	movq	-24(%rax), %rax
	movq	%rcx, 64(%rsp,%rax)
.L309:
	movq	32(%rsp), %rdi
	leaq	16+_ZTVSt9basic_iosIcSt11char_traitsIcEE(%rip), %rax
	movq	%rax, 152(%rsp)
	call	_ZNSt8ios_baseD2Ev@PLT
	movq	424(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L399
.L378:
	movq	%rbx, %rdi
.LEHB24:
	call	_Unwind_Resume@PLT
.LEHE24:
.L306:
	orl	$-1, %edx
	lock xaddl	%edx, (%rcx)
	jmp	.L307
.L386:
	endbr64
	movq	%rax, %rbx
	jmp	.L353
.L381:
	endbr64
	movq	%rax, %rbx
	jmp	.L366
.L385:
	endbr64
	movq	%rax, %rbx
	jmp	.L354
.L382:
	endbr64
	movq	%rax, %rbp
.L377:
	movq	%rbx, %rdi
	movq	%rbp, %rbx
	call	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0
	jmp	.L366
	.cfi_endproc
.LFE15360:
	.section	.gcc_except_table._ZNSt8__detaillsIcSt11char_traitsIcERKSsEERSt13basic_ostreamIT_T0_ES9_RKNS_14_Quoted_stringIT1_S6_EE.isra.0,"aG",@progbits,_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE,comdat
.LLSDA15360:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE15360-.LLSDACSB15360
.LLSDACSB15360:
	.uleb128 .LEHB15-.LFB15360
	.uleb128 .LEHE15-.LEHB15
	.uleb128 .L383-.LFB15360
	.uleb128 0
	.uleb128 .LEHB16-.LFB15360
	.uleb128 .LEHE16-.LEHB16
	.uleb128 .L384-.LFB15360
	.uleb128 0
	.uleb128 .LEHB17-.LFB15360
	.uleb128 .LEHE17-.LEHB17
	.uleb128 .L381-.LFB15360
	.uleb128 0
	.uleb128 .LEHB18-.LFB15360
	.uleb128 .LEHE18-.LEHB18
	.uleb128 .L385-.LFB15360
	.uleb128 0
	.uleb128 .LEHB19-.LFB15360
	.uleb128 .LEHE19-.LEHB19
	.uleb128 .L382-.LFB15360
	.uleb128 0
	.uleb128 .LEHB20-.LFB15360
	.uleb128 .LEHE20-.LEHB20
	.uleb128 .L381-.LFB15360
	.uleb128 0
	.uleb128 .LEHB21-.LFB15360
	.uleb128 .LEHE21-.LEHB21
	.uleb128 .L385-.LFB15360
	.uleb128 0
	.uleb128 .LEHB22-.LFB15360
	.uleb128 .LEHE22-.LEHB22
	.uleb128 .L386-.LFB15360
	.uleb128 0
	.uleb128 .LEHB23-.LFB15360
	.uleb128 .LEHE23-.LEHB23
	.uleb128 .L385-.LFB15360
	.uleb128 0
	.uleb128 .LEHB24-.LFB15360
	.uleb128 .LEHE24-.LEHB24
	.uleb128 0
	.uleb128 0
.LLSDACSE15360:
	.section	.text._ZNSt8__detaillsIcSt11char_traitsIcERKSsEERSt13basic_ostreamIT_T0_ES9_RKNS_14_Quoted_stringIT1_S6_EE.isra.0,"axG",@progbits,_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE,comdat
	.size	_ZNSt8__detaillsIcSt11char_traitsIcERKSsEERSt13basic_ostreamIT_T0_ES9_RKNS_14_Quoted_stringIT1_S6_EE.isra.0, .-_ZNSt8__detaillsIcSt11char_traitsIcERKSsEERSt13basic_ostreamIT_T0_ES9_RKNS_14_Quoted_stringIT1_S6_EE.isra.0
	.section	.text._ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE,"axG",@progbits,_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE,comdat
	.p2align 4
	.weak	_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE
	.type	_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE, @function
_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE:
.LFB13088:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA13088
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movq	%rdi, %rbx
	subq	$48, %rsp
	.cfi_def_cfa_offset 64
	movq	(%rsi), %rdi
	movq	%fs:40, %rax
	movq	%rax, 40(%rsp)
	xorl	%eax, %eax
	leaq	24+_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %rax
	movq	-24(%rdi), %rsi
	addq	%rdi, %rsi
	cmpq	%rsi, %rdi
	je	.L419
.LEHB25:
	call	_ZNSs12_S_constructIPKcEEPcT_S3_RKSaIcESt20forward_iterator_tag.part.0.isra.0
.LEHE25:
.L419:
	movq	%rax, 8(%rsp)
	leaq	8(%rsp), %rax
	leaq	16(%rsp), %rsi
	movq	%rbx, %rdi
	movq	%rax, 16(%rsp)
	movl	$23586, %eax
	movw	%ax, 24(%rsp)
.LEHB26:
	call	_ZNSt8__detaillsIcSt11char_traitsIcERKSsEERSt13basic_ostreamIT_T0_ES9_RKNS_14_Quoted_stringIT1_S6_EE.isra.0
.LEHE26:
	movq	8(%rsp), %rax
	leaq	_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %rdx
	leaq	-24(%rax), %rdi
	cmpq	%rdx, %rdi
	jne	.L433
.L421:
	movq	40(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L430
	addq	$48, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 16
	movq	%rbx, %rax
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L433:
	.cfi_restore_state
	cmpb	$0, __libc_single_threaded(%rip)
	je	.L422
	movl	-8(%rax), %edx
	leal	-1(%rdx), %ecx
	movl	%ecx, -8(%rax)
.L423:
	testl	%edx, %edx
	jg	.L421
	movq	-16(%rax), %rsi
	addq	$25, %rsi
	call	_ZdlPvm@PLT
	jmp	.L421
	.p2align 4,,10
	.p2align 3
.L422:
	movl	$-1, %edx
	lock xaddl	%edx, -8(%rax)
	jmp	.L423
.L425:
	movq	8(%rsp), %rax
	leaq	-24(%rax), %rdi
	call	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0
	movq	40(%rsp), %rax
	subq	%fs:40, %rax
	je	.L426
.L430:
	call	__stack_chk_fail@PLT
.L429:
	endbr64
	movq	%rax, %rbx
	jmp	.L425
.L426:
	movq	%rbx, %rdi
.LEHB27:
	call	_Unwind_Resume@PLT
.LEHE27:
	.cfi_endproc
.LFE13088:
	.section	.gcc_except_table._ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE,"aG",@progbits,_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE,comdat
.LLSDA13088:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE13088-.LLSDACSB13088
.LLSDACSB13088:
	.uleb128 .LEHB25-.LFB13088
	.uleb128 .LEHE25-.LEHB25
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB26-.LFB13088
	.uleb128 .LEHE26-.LEHB26
	.uleb128 .L429-.LFB13088
	.uleb128 0
	.uleb128 .LEHB27-.LFB13088
	.uleb128 .LEHE27-.LEHB27
	.uleb128 0
	.uleb128 0
.LLSDACSE13088:
	.section	.text._ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE,"axG",@progbits,_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE,comdat
	.size	_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE, .-_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE
	.section	.rodata.str1.1
.LC8:
	.string	"old"
.LC9:
	.string	"b"
.LC10:
	.string	"a"
.LC11:
	.string	"f.txt"
.LC12:
	.string	"text"
.LC13:
	.string	"a/../x"
.LC14:
	.string	"a/f.txt"
.LC15:
	.string	"no"
	.section	.text.unlikely
.LCOLDB16:
	.section	.text.startup,"ax",@progbits
.LHOTB16:
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB12133:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA12133
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	leaq	3+.LC8(%rip), %rsi
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	leaq	-3(%rsi), %rdi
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
	subq	$776, %rsp
	.cfi_def_cfa_offset 832
	movq	%fs:40, %rax
	movq	%rax, 760(%rsp)
	xorl	%eax, %eax
	leaq	56(%rsp), %rbx
.LEHB28:
	call	_ZNSs12_S_constructIPKcEEPcT_S3_RKSaIcESt20forward_iterator_tag.part.0.isra.0
.LEHE28:
	movq	%rbx, %rdi
	movq	%rax, 48(%rsp)
.LEHB29:
	call	_ZNSt10filesystem4path5_ListC1Ev@PLT
.LEHE29:
	leaq	48(%rsp), %rdi
	movq	%rdi, 8(%rsp)
.LEHB30:
	call	_ZNSt10filesystem4path14_M_split_cmptsEv@PLT
.LEHE30:
	movq	8(%rsp), %rbx
	movq	%rbx, %rdi
.LEHB31:
	call	_ZNSt10filesystem10remove_allERKNS_4pathE@PLT
	leaq	176(%rsp), %r12
	movl	$2, %edx
	leaq	.LC9(%rip), %rsi
	movq	%r12, %rdi
	call	_ZNSt10filesystem4pathC1IA2_cS0_EERKT_NS0_6formatE
.LEHE31:
	leaq	144(%rsp), %r13
	leaq	.LC10(%rip), %r14
	movl	$2, %edx
	movq	%r14, %rsi
	movq	%r13, %rdi
.LEHB32:
	call	_ZNSt10filesystem4pathC1IA2_cS0_EERKT_NS0_6formatE
.LEHE32:
	leaq	160(%rsp), %rbp
	movq	%r13, %rdx
	movq	%rbx, %rsi
	movq	%rbp, %rdi
.LEHB33:
	call	_ZNSt10filesystemdvERKNS_4pathES2_
.LEHE33:
	leaq	192(%rsp), %rbx
	movq	%r12, %rdx
	movq	%rbp, %rsi
	movq	%rbx, %rdi
.LEHB34:
	call	_ZNSt10filesystemdvERKNS_4pathES2_
.LEHE34:
	movq	%rbx, %rdi
.LEHB35:
	call	_ZNSt10filesystem18create_directoriesERKNS_4pathE@PLT
.LEHE35:
	movq	%rbx, %rdi
	call	_ZNSt10filesystem4pathD1Ev
	movq	%rbp, %rdi
	call	_ZNSt10filesystem4pathD1Ev
	movq	%r13, %rdi
	call	_ZNSt10filesystem4pathD1Ev
	movq	%r12, %rdi
	call	_ZNSt10filesystem4pathD1Ev
	leaq	5+.LC11(%rip), %rsi
	leaq	-5(%rsi), %rdi
.LEHB36:
	call	_ZNSs12_S_constructIPKcEEPcT_S3_RKSaIcESt20forward_iterator_tag.part.0.isra.0
.LEHE36:
	leaq	184(%rsp), %r15
	movq	%rax, 176(%rsp)
	movq	%r15, %rdi
.LEHB37:
	call	_ZNSt10filesystem4path5_ListC1Ev@PLT
.LEHE37:
	movq	%r12, %rdi
.LEHB38:
	call	_ZNSt10filesystem4path14_M_split_cmptsEv@PLT
.LEHE38:
	movl	$2, %edx
	movq	%r14, %rsi
	movq	%r13, %rdi
.LEHB39:
	call	_ZNSt10filesystem4pathC1IA2_cS0_EERKT_NS0_6formatE
.LEHE39:
	movq	8(%rsp), %rsi
	movq	%r13, %rdx
	movq	%rbp, %rdi
.LEHB40:
	call	_ZNSt10filesystemdvERKNS_4pathES2_
.LEHE40:
	movq	%r12, %rdx
	movq	%rbp, %rsi
	movq	%rbx, %rdi
.LEHB41:
	call	_ZNSt10filesystemdvERKNS_4pathES2_
.LEHE41:
	leaq	240(%rsp), %r14
	movq	192(%rsp), %rsi
	movl	$16, %edx
	movq	%r14, %rdi
.LEHB42:
	call	_ZNSt14basic_ofstreamIcSt11char_traitsIcEEC1EPKcSt13_Ios_Openmode@PLT
.LEHE42:
	leaq	.LC12(%rip), %rsi
	movq	%r14, %rdi
.LEHB43:
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
.LEHE43:
	movq	%r14, %rdi
	leaq	200(%rsp), %r15
	call	_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev@PLT
	movq	%rbx, %rdi
	call	_ZNSt10filesystem4pathD1Ev
	movq	%rbp, %rdi
	call	_ZNSt10filesystem4pathD1Ev
	movq	%r13, %rdi
	call	_ZNSt10filesystem4pathD1Ev
	movq	%r12, %rdi
	call	_ZNSt10filesystem4pathD1Ev
	movq	8(%rsp), %rsi
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	leaq	128(%rsp), %rax
	movq	%r15, 216(%rsp)
	movq	%rax, %rdi
	movq	%r15, 224(%rsp)
	movl	$0, 200(%rsp)
	movq	$0, 208(%rsp)
	movq	$0, 232(%rsp)
	movq	%rax, 16(%rsp)
.LEHB44:
	call	_ZNSt10filesystem28recursive_directory_iteratorC1ERKNS_4pathENS_17directory_optionsEPSt10error_code@PLT
.LEHE44:
	movdqa	128(%rsp), %xmm1
	movq	136(%rsp), %rdi
	movaps	%xmm1, 176(%rsp)
	testq	%rdi, %rdi
	je	.L443
	call	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE15_M_add_ref_copyEv
.L443:
	movdqa	176(%rsp), %xmm2
	pxor	%xmm0, %xmm0
	movq	%r12, %rdi
	movaps	%xmm0, 176(%rsp)
	movaps	%xmm2, 160(%rsp)
	call	_ZNSt10filesystem28recursive_directory_iteratorD1Ev@PLT
	movq	136(%rsp), %rdi
	movdqa	128(%rsp), %xmm3
	movaps	%xmm3, 144(%rsp)
	testq	%rdi, %rdi
	je	.L444
	call	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE15_M_add_ref_copyEv
.L444:
	pxor	%xmm0, %xmm0
	movq	%r13, %rdi
	leaq	_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %r14
	movaps	%xmm0, 176(%rsp)
	call	_ZNSt10filesystem28recursive_directory_iteratorD1Ev@PLT
.L445:
	movq	168(%rsp), %rax
	cmpq	%rax, 184(%rsp)
	je	.L544
	movq	%rbp, %rdi
	call	_ZNKSt10filesystem28recursive_directory_iteratordeEv@PLT
	movq	(%rax), %rdi
	movq	-24(%rdi), %rsi
	addq	%rdi, %rsi
	cmpq	%rsi, %rdi
	je	.L492
.LEHB45:
	call	_ZNSs12_S_constructIPKcEEPcT_S3_RKSaIcESt20forward_iterator_tag.part.0.isra.0
.LEHE45:
.L454:
	movq	%r13, %rsi
	movq	%rbx, %rdi
	movq	%rax, 144(%rsp)
.LEHB46:
	call	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE16_M_insert_uniqueISsEESt4pairISt17_Rb_tree_iteratorISsEbEOT_
.LEHE46:
	movq	144(%rsp), %rax
	leaq	-24(%rax), %rdi
	cmpq	%r14, %rdi
	jne	.L545
.L447:
	movq	%rbp, %rdi
.LEHB47:
	call	_ZNSt10filesystem28recursive_directory_iteratorppEv@PLT
.LEHE47:
	jmp	.L445
	.p2align 4,,10
	.p2align 3
.L544:
	movq	%r12, %rdi
	leaq	_ZSt4cout(%rip), %r14
	call	_ZNSt10filesystem28recursive_directory_iteratorD1Ev@PLT
	movq	%rbp, %rdi
	call	_ZNSt10filesystem28recursive_directory_iteratorD1Ev@PLT
	movq	16(%rsp), %rdi
	call	_ZNSt10filesystem28recursive_directory_iteratorD1Ev@PLT
	movq	216(%rsp), %rbx
	cmpq	%r15, %rbx
	jne	.L452
	jmp	.L453
	.p2align 4,,10
	.p2align 3
.L546:
	movl	$1, %edx
	movq	%r12, %rsi
.LEHB48:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	movq	%rbx, %rdi
	call	_ZSt18_Rb_tree_incrementPKSt18_Rb_tree_node_base@PLT
	movq	%rax, %rbx
	cmpq	%r15, %rax
	je	.L453
.L452:
	movq	32(%rbx), %rsi
	movq	%r14, %rdi
	movq	-24(%rsi), %rdx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	movb	$32, 176(%rsp)
	movq	%rax, %rdi
	movq	(%rax), %rax
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rdi,%rax)
	jne	.L546
	movl	$32, %esi
	call	_ZNSo3putEc@PLT
	movq	%rbx, %rdi
	call	_ZSt18_Rb_tree_incrementPKSt18_Rb_tree_node_base@PLT
	movq	%rax, %rbx
	cmpq	%r15, %rax
	jne	.L452
.L453:
	leaq	6+.LC13(%rip), %rsi
	leaq	-6(%rsi), %rdi
	call	_ZNSs12_S_constructIPKcEEPcT_S3_RKSaIcESt20forward_iterator_tag.part.0.isra.0
.LEHE48:
	leaq	72(%rsp), %rbx
	movq	%rax, 64(%rsp)
	movq	%rbx, %rdi
.LEHB49:
	call	_ZNSt10filesystem4path5_ListC1Ev@PLT
.LEHE49:
	leaq	64(%rsp), %rax
	movq	%rax, %rdi
	movq	%rax, 24(%rsp)
.LEHB50:
	call	_ZNSt10filesystem4path14_M_split_cmptsEv@PLT
.LEHE50:
	leaq	80(%rsp), %rax
	movq	24(%rsp), %rdx
	movq	8(%rsp), %rsi
	movq	%rax, %rdi
	movq	%rax, 32(%rsp)
	movq	%rax, %rbx
.LEHB51:
	call	_ZNSt10filesystemdvERKNS_4pathES2_
.LEHE51:
	leaq	96(%rsp), %r15
	movq	%rbx, %rsi
	movq	%rbx, 32(%rsp)
	movq	%r15, %rdi
.LEHB52:
	call	_ZNKSt10filesystem4path16lexically_normalEv@PLT
.LEHE52:
	leaq	_ZSt4cout(%rip), %r14
	movq	%r15, %rsi
	movq	%r14, %rdi
.LEHB53:
	call	_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE
	leaq	112(%rsp), %rbx
	movl	$2, %edx
	movq	%rax, 40(%rsp)
	leaq	.LC14(%rip), %rsi
	movq	%rbx, %rdi
	call	_ZNSt10filesystem4pathC1IA8_cS0_EERKT_NS0_6formatE
.LEHE53:
	movq	8(%rsp), %rsi
	movq	16(%rsp), %rdi
	movq	%rbx, %rdx
.LEHB54:
	call	_ZNSt10filesystemdvERKNS_4pathES2_
.LEHE54:
	movq	16(%rsp), %rdi
.LEHB55:
	call	_ZNSt10filesystem9file_sizeERKNS_4pathE@PLT
	movq	40(%rsp), %rdi
	movq	%rax, %rsi
	call	_ZNSo9_M_insertImEERSoT_@PLT
	movq	%rax, %rdi
	movl	$32, %esi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movl	$2, %edx
	leaq	.LC14(%rip), %rsi
	movq	%r13, %rdi
	movq	%rax, 40(%rsp)
	call	_ZNSt10filesystem4pathC1IA8_cS0_EERKT_NS0_6formatE
.LEHE55:
	movq	8(%rsp), %rsi
	movq	%r13, %rdx
	movq	%rbp, %rdi
.LEHB56:
	call	_ZNSt10filesystemdvERKNS_4pathES2_
.LEHE56:
	movq	%rbp, %rsi
	movq	%r12, %rdi
.LEHB57:
	call	_ZNKSt10filesystem4path9extensionEv
.LEHE57:
	movq	40(%rsp), %rdi
	movq	%r12, %rsi
.LEHB58:
	call	_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE
	movq	%rax, %rdi
	movl	$10, %esi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
.LEHE58:
	movq	%r12, %rdi
	call	_ZNSt10filesystem4pathD1Ev
	movq	%rbp, %rdi
	call	_ZNSt10filesystem4pathD1Ev
	movq	%r13, %rdi
	call	_ZNSt10filesystem4pathD1Ev
	movq	16(%rsp), %rdi
	call	_ZNSt10filesystem4pathD1Ev
	movq	%rbx, %rdi
	call	_ZNSt10filesystem4pathD1Ev
	movq	%r15, %rdi
	call	_ZNSt10filesystem4pathD1Ev
	movq	32(%rsp), %rdi
	call	_ZNSt10filesystem4pathD1Ev
	movq	24(%rsp), %rdi
	call	_ZNSt10filesystem4pathD1Ev
	leaq	2+.LC15(%rip), %rsi
	leaq	-2(%rsi), %rdi
.LEHB59:
	call	_ZNSs12_S_constructIPKcEEPcT_S3_RKSaIcESt20forward_iterator_tag.part.0.isra.0
.LEHE59:
	leaq	168(%rsp), %rbx
	movq	%rax, 160(%rsp)
	movq	%rbx, %rdi
.LEHB60:
	call	_ZNSt10filesystem4path5_ListC1Ev@PLT
.LEHE60:
	movq	%rbp, %rdi
.LEHB61:
	call	_ZNSt10filesystem4path14_M_split_cmptsEv@PLT
.LEHE61:
	movq	8(%rsp), %rsi
	movq	%rbp, %rdx
	movq	%r12, %rdi
.LEHB62:
	call	_ZNSt10filesystemdvERKNS_4pathES2_
.LEHE62:
	movq	%r12, %rdi
.LEHB63:
	call	_ZNSt10filesystem9file_sizeERKNS_4pathE@PLT
.LEHE63:
	movq	%r12, %rdi
	call	_ZNSt10filesystem4pathD1Ev
	movq	%rbp, %rdi
	call	_ZNSt10filesystem4pathD1Ev
.L488:
	movq	8(%rsp), %rbx
	movq	%rbx, %rdi
.LEHB64:
	call	_ZNSt10filesystem10remove_allERKNS_4pathE@PLT
	movq	%rax, %rsi
	movq	%r14, %rdi
	call	_ZNSo9_M_insertImEERSoT_@PLT
	movq	%rax, %rdi
	movl	$10, %esi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
.LEHE64:
	movq	208(%rsp), %rdi
	call	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE.isra.0
	movq	%rbx, %rdi
	call	_ZNSt10filesystem4pathD1Ev
	movq	760(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L547
	addq	$776, %rsp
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
.L492:
	.cfi_restore_state
	leaq	24+_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %rax
	jmp	.L454
.L545:
	cmpb	$0, __libc_single_threaded(%rip)
	je	.L448
	movl	-8(%rax), %edx
	leal	-1(%rdx), %ecx
	movl	%ecx, -8(%rax)
.L449:
	testl	%edx, %edx
	jg	.L447
	movq	-16(%rax), %rsi
	addq	$25, %rsi
	call	_ZdlPvm@PLT
	jmp	.L447
.L448:
	orl	$-1, %edx
	lock xaddl	%edx, -8(%rax)
	jmp	.L449
.L547:
	call	__stack_chk_fail@PLT
.L522:
	endbr64
	movq	%rax, %rbx
	jmp	.L460
.L504:
	endbr64
	movq	%rax, %rbx
	jmp	.L476
.L535:
	endbr64
	jmp	.L536
.L502:
	endbr64
	movq	%rax, %r15
	jmp	.L470
.L501:
	endbr64
	movq	%rax, %r15
	jmp	.L471
.L499:
	endbr64
	movq	%rax, %rbx
	jmp	.L473
.L498:
	endbr64
	movq	%rax, %rbx
	jmp	.L474
.L500:
	endbr64
	movq	%rax, %rbx
	jmp	.L472
.L521:
	endbr64
	movq	%rax, %rbx
	jmp	.L440
.L520:
	endbr64
	movq	%rax, %rbx
	jmp	.L441
.L497:
	endbr64
	movq	%rax, %r14
	jmp	.L466
.L496:
	endbr64
	movq	%rax, %rbx
	jmp	.L467
.L495:
	endbr64
	movq	%rax, %rbx
	jmp	.L468
.L494:
	endbr64
	movq	%rax, %rbx
	jmp	.L469
.L493:
	endbr64
	movq	%rax, %rbx
	jmp	.L442
.L519:
	endbr64
	movq	%rax, %rbp
	jmp	.L436
.L512:
	endbr64
	movq	%rax, %r14
	jmp	.L478
.L525:
	endbr64
	movq	%rax, %rbp
	movq	%rdx, %r12
	jmp	.L463
.L508:
	endbr64
	movq	%rax, %rbx
	jmp	.L482
.L516:
	endbr64
	movq	%rax, %rbx
	movq	%rdx, %r13
	jmp	.L485
.L510:
	endbr64
	movq	%rax, %rbp
	jmp	.L480
.L514:
	endbr64
	movq	%rax, %rbx
	movq	%rdx, %rax
	jmp	.L465
.L506:
	endbr64
	movq	%rax, %rbx
	jmp	.L484
.L503:
	endbr64
	movq	%rax, %rbx
	jmp	.L475
.L511:
	endbr64
	movq	%rax, %rbp
	jmp	.L479
.L524:
	endbr64
	movq	%rax, %rbx
	movq	%rdx, %r12
	jmp	.L464
.L507:
	endbr64
	movq	%rax, %rbx
	jmp	.L483
.L515:
	endbr64
	movq	%rax, %rbx
	movq	%rdx, %r13
	jmp	.L486
.L509:
	endbr64
	movq	%rax, %rbp
	jmp	.L481
.L513:
	endbr64
	movq	%rax, %r14
	jmp	.L477
.L523:
	endbr64
	movq	%rax, %rbp
	jmp	.L459
.L518:
	endbr64
	movq	%rax, %rbp
	jmp	.L437
	.section	.gcc_except_table,"a",@progbits
	.align 4
.LLSDA12133:
	.byte	0xff
	.byte	0x9b
	.uleb128 .LLSDATT12133-.LLSDATTD12133
.LLSDATTD12133:
	.byte	0x1
	.uleb128 .LLSDACSE12133-.LLSDACSB12133
.LLSDACSB12133:
	.uleb128 .LEHB28-.LFB12133
	.uleb128 .LEHE28-.LEHB28
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB29-.LFB12133
	.uleb128 .LEHE29-.LEHB29
	.uleb128 .L518-.LFB12133
	.uleb128 0
	.uleb128 .LEHB30-.LFB12133
	.uleb128 .LEHE30-.LEHB30
	.uleb128 .L519-.LFB12133
	.uleb128 0
	.uleb128 .LEHB31-.LFB12133
	.uleb128 .LEHE31-.LEHB31
	.uleb128 .L493-.LFB12133
	.uleb128 0
	.uleb128 .LEHB32-.LFB12133
	.uleb128 .LEHE32-.LEHB32
	.uleb128 .L494-.LFB12133
	.uleb128 0
	.uleb128 .LEHB33-.LFB12133
	.uleb128 .LEHE33-.LEHB33
	.uleb128 .L495-.LFB12133
	.uleb128 0
	.uleb128 .LEHB34-.LFB12133
	.uleb128 .LEHE34-.LEHB34
	.uleb128 .L496-.LFB12133
	.uleb128 0
	.uleb128 .LEHB35-.LFB12133
	.uleb128 .LEHE35-.LEHB35
	.uleb128 .L497-.LFB12133
	.uleb128 0
	.uleb128 .LEHB36-.LFB12133
	.uleb128 .LEHE36-.LEHB36
	.uleb128 .L493-.LFB12133
	.uleb128 0
	.uleb128 .LEHB37-.LFB12133
	.uleb128 .LEHE37-.LEHB37
	.uleb128 .L520-.LFB12133
	.uleb128 0
	.uleb128 .LEHB38-.LFB12133
	.uleb128 .LEHE38-.LEHB38
	.uleb128 .L521-.LFB12133
	.uleb128 0
	.uleb128 .LEHB39-.LFB12133
	.uleb128 .LEHE39-.LEHB39
	.uleb128 .L498-.LFB12133
	.uleb128 0
	.uleb128 .LEHB40-.LFB12133
	.uleb128 .LEHE40-.LEHB40
	.uleb128 .L499-.LFB12133
	.uleb128 0
	.uleb128 .LEHB41-.LFB12133
	.uleb128 .LEHE41-.LEHB41
	.uleb128 .L500-.LFB12133
	.uleb128 0
	.uleb128 .LEHB42-.LFB12133
	.uleb128 .LEHE42-.LEHB42
	.uleb128 .L501-.LFB12133
	.uleb128 0
	.uleb128 .LEHB43-.LFB12133
	.uleb128 .LEHE43-.LEHB43
	.uleb128 .L502-.LFB12133
	.uleb128 0
	.uleb128 .LEHB44-.LFB12133
	.uleb128 .LEHE44-.LEHB44
	.uleb128 .L535-.LFB12133
	.uleb128 0
	.uleb128 .LEHB45-.LFB12133
	.uleb128 .LEHE45-.LEHB45
	.uleb128 .L504-.LFB12133
	.uleb128 0
	.uleb128 .LEHB46-.LFB12133
	.uleb128 .LEHE46-.LEHB46
	.uleb128 .L503-.LFB12133
	.uleb128 0
	.uleb128 .LEHB47-.LFB12133
	.uleb128 .LEHE47-.LEHB47
	.uleb128 .L504-.LFB12133
	.uleb128 0
	.uleb128 .LEHB48-.LFB12133
	.uleb128 .LEHE48-.LEHB48
	.uleb128 .L535-.LFB12133
	.uleb128 0
	.uleb128 .LEHB49-.LFB12133
	.uleb128 .LEHE49-.LEHB49
	.uleb128 .L522-.LFB12133
	.uleb128 0
	.uleb128 .LEHB50-.LFB12133
	.uleb128 .LEHE50-.LEHB50
	.uleb128 .L523-.LFB12133
	.uleb128 0
	.uleb128 .LEHB51-.LFB12133
	.uleb128 .LEHE51-.LEHB51
	.uleb128 .L506-.LFB12133
	.uleb128 0
	.uleb128 .LEHB52-.LFB12133
	.uleb128 .LEHE52-.LEHB52
	.uleb128 .L507-.LFB12133
	.uleb128 0
	.uleb128 .LEHB53-.LFB12133
	.uleb128 .LEHE53-.LEHB53
	.uleb128 .L508-.LFB12133
	.uleb128 0
	.uleb128 .LEHB54-.LFB12133
	.uleb128 .LEHE54-.LEHB54
	.uleb128 .L509-.LFB12133
	.uleb128 0
	.uleb128 .LEHB55-.LFB12133
	.uleb128 .LEHE55-.LEHB55
	.uleb128 .L510-.LFB12133
	.uleb128 0
	.uleb128 .LEHB56-.LFB12133
	.uleb128 .LEHE56-.LEHB56
	.uleb128 .L511-.LFB12133
	.uleb128 0
	.uleb128 .LEHB57-.LFB12133
	.uleb128 .LEHE57-.LEHB57
	.uleb128 .L512-.LFB12133
	.uleb128 0
	.uleb128 .LEHB58-.LFB12133
	.uleb128 .LEHE58-.LEHB58
	.uleb128 .L513-.LFB12133
	.uleb128 0
	.uleb128 .LEHB59-.LFB12133
	.uleb128 .LEHE59-.LEHB59
	.uleb128 .L514-.LFB12133
	.uleb128 0x3
	.uleb128 .LEHB60-.LFB12133
	.uleb128 .LEHE60-.LEHB60
	.uleb128 .L524-.LFB12133
	.uleb128 0x3
	.uleb128 .LEHB61-.LFB12133
	.uleb128 .LEHE61-.LEHB61
	.uleb128 .L525-.LFB12133
	.uleb128 0x3
	.uleb128 .LEHB62-.LFB12133
	.uleb128 .LEHE62-.LEHB62
	.uleb128 .L515-.LFB12133
	.uleb128 0x3
	.uleb128 .LEHB63-.LFB12133
	.uleb128 .LEHE63-.LEHB63
	.uleb128 .L516-.LFB12133
	.uleb128 0x3
	.uleb128 .LEHB64-.LFB12133
	.uleb128 .LEHE64-.LEHB64
	.uleb128 .L535-.LFB12133
	.uleb128 0
.LLSDACSE12133:
	.byte	0
	.byte	0
	.byte	0x1
	.byte	0x7d
	.align 4
	.long	DW.ref._ZTINSt10filesystem16filesystem_errorE-.
.LLSDATT12133:
	.section	.text.startup
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDAC12133
	.type	main.cold, @function
main.cold:
.LFSB12133:
.L459:
	.cfi_def_cfa_offset 832
	.cfi_offset 3, -56
	.cfi_offset 6, -48
	.cfi_offset 12, -40
	.cfi_offset 13, -32
	.cfi_offset 14, -24
	.cfi_offset 15, -16
	movq	%rbx, %rdi
	movq	%rbp, %rbx
	call	_ZNSt10unique_ptrINSt10filesystem4path5_List5_ImplENS2_13_Impl_deleterEED1Ev
.L460:
	movq	64(%rsp), %rax
	leaq	-24(%rax), %rdi
	call	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0
.L461:
	movq	208(%rsp), %rdi
	call	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE.isra.0
.L442:
	movq	8(%rsp), %rdi
	call	_ZNSt10filesystem4pathD1Ev
	movq	760(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L548
	movq	%rbx, %rdi
.LEHB65:
	call	_Unwind_Resume@PLT
.L475:
	movq	144(%rsp), %rax
	leaq	-24(%rax), %rdi
	call	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0
.L476:
	movq	%r12, %rdi
	call	_ZNSt10filesystem28recursive_directory_iteratorD1Ev@PLT
	movq	%rbp, %rdi
	call	_ZNSt10filesystem28recursive_directory_iteratorD1Ev@PLT
	movq	16(%rsp), %rdi
	call	_ZNSt10filesystem28recursive_directory_iteratorD1Ev@PLT
	jmp	.L461
.L548:
	call	__stack_chk_fail@PLT
.L505:
	endbr64
.L536:
	movq	%rax, %rbx
	jmp	.L461
.L470:
	movq	%r14, %rdi
	call	_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev@PLT
.L471:
	movq	%rbx, %rdi
	movq	%r15, %rbx
	call	_ZNSt10filesystem4pathD1Ev
.L472:
	movq	%rbp, %rdi
	call	_ZNSt10filesystem4pathD1Ev
.L473:
	movq	%r13, %rdi
	call	_ZNSt10filesystem4pathD1Ev
.L474:
	movq	%r12, %rdi
	call	_ZNSt10filesystem4pathD1Ev
	jmp	.L442
.L440:
	movq	%r15, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem4path5_List5_ImplENS2_13_Impl_deleterEED1Ev
.L441:
	movq	176(%rsp), %rax
	leaq	-24(%rax), %rdi
	call	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0
	jmp	.L442
.L466:
	movq	%rbx, %rdi
	movq	%r14, %rbx
	call	_ZNSt10filesystem4pathD1Ev
.L467:
	movq	%rbp, %rdi
	call	_ZNSt10filesystem4pathD1Ev
.L468:
	movq	%r13, %rdi
	call	_ZNSt10filesystem4pathD1Ev
.L469:
	movq	%r12, %rdi
	call	_ZNSt10filesystem4pathD1Ev
	jmp	.L442
.L436:
	movq	%rbx, %rdi
	call	_ZNSt10unique_ptrINSt10filesystem4path5_List5_ImplENS2_13_Impl_deleterEED1Ev
.L437:
	movq	48(%rsp), %rax
	leaq	-24(%rax), %rdi
	call	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0
	movq	760(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L549
	movq	%rbp, %rdi
	call	_Unwind_Resume@PLT
.LEHE65:
.L477:
	movq	%r12, %rdi
	call	_ZNSt10filesystem4pathD1Ev
.L478:
	movq	%rbp, %rdi
	movq	%r14, %rbp
	call	_ZNSt10filesystem4pathD1Ev
.L479:
	movq	%r13, %rdi
	call	_ZNSt10filesystem4pathD1Ev
.L480:
	movq	16(%rsp), %rdi
	call	_ZNSt10filesystem4pathD1Ev
.L481:
	movq	%rbx, %rdi
	movq	%rbp, %rbx
	call	_ZNSt10filesystem4pathD1Ev
.L482:
	movq	%r15, %rdi
	call	_ZNSt10filesystem4pathD1Ev
.L483:
	movq	32(%rsp), %rdi
	call	_ZNSt10filesystem4pathD1Ev
.L484:
	movq	24(%rsp), %rdi
	call	_ZNSt10filesystem4pathD1Ev
	jmp	.L461
.L549:
	call	__stack_chk_fail@PLT
.L463:
	movq	%rbx, %rdi
	movq	%rbp, %rbx
	call	_ZNSt10unique_ptrINSt10filesystem4path5_List5_ImplENS2_13_Impl_deleterEED1Ev
.L464:
	movq	160(%rsp), %rax
	leaq	-24(%rax), %rdi
	call	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0
	movq	%r12, %rax
.L465:
	subq	$1, %rax
	jne	.L461
	movq	%rbx, %rdi
	call	__cxa_begin_catch@PLT
	movq	%rax, %rbx
	movq	(%rax), %rax
	movq	%rbx, %rdi
	call	*16(%rax)
	movq	%r14, %rdi
	movq	%rax, %rsi
.LEHB66:
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc@PLT
	movq	%rbx, %rdi
	movq	%rax, %rbp
	call	_ZNKSt10filesystem16filesystem_error5path1Ev@PLT
	movq	%rbp, %rdi
	movq	%rax, %rsi
	call	_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE
	movq	%rax, %rdi
	movl	$10, %esi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
.LEHE66:
.LEHB67:
	call	__cxa_end_catch@PLT
.LEHE67:
	jmp	.L488
.L517:
	endbr64
	movq	%rax, %rbx
	call	__cxa_end_catch@PLT
	jmp	.L461
.L485:
	movq	%r12, %rdi
	call	_ZNSt10filesystem4pathD1Ev
.L486:
	movq	%rbp, %rdi
	call	_ZNSt10filesystem4pathD1Ev
	movq	%r13, %rax
	jmp	.L465
	.cfi_endproc
.LFE12133:
	.section	.gcc_except_table
	.align 4
.LLSDAC12133:
	.byte	0xff
	.byte	0x9b
	.uleb128 .LLSDATTC12133-.LLSDATTDC12133
.LLSDATTDC12133:
	.byte	0x1
	.uleb128 .LLSDACSEC12133-.LLSDACSBC12133
.LLSDACSBC12133:
	.uleb128 .LEHB65-.LCOLDB16
	.uleb128 .LEHE65-.LEHB65
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB66-.LCOLDB16
	.uleb128 .LEHE66-.LEHB66
	.uleb128 .L517-.LCOLDB16
	.uleb128 0
	.uleb128 .LEHB67-.LCOLDB16
	.uleb128 .LEHE67-.LEHB67
	.uleb128 .L505-.LCOLDB16
	.uleb128 0
.LLSDACSEC12133:
	.byte	0
	.byte	0
	.byte	0x1
	.byte	0x7d
	.align 4
	.long	DW.ref._ZTINSt10filesystem16filesystem_errorE-.
.LLSDATTC12133:
	.section	.text.unlikely
	.section	.text.startup
	.size	main, .-main
	.section	.text.unlikely
	.size	main.cold, .-main.cold
.LCOLDE16:
	.section	.text.startup
.LHOTE16:
	.section	.data.rel.ro,"aw"
	.align 8
.LC4:
	.quad	_ZTVSt19basic_ostringstreamIcSt11char_traitsIcESaIcEE+24
	.align 8
.LC5:
	.quad	_ZTVSt15basic_streambufIcSt11char_traitsIcEE+16
	.align 8
.LC6:
	.quad	_ZTVSt15basic_stringbufIcSt11char_traitsIcESaIcEE+16
	.hidden	DW.ref._ZTINSt10filesystem16filesystem_errorE
	.weak	DW.ref._ZTINSt10filesystem16filesystem_errorE
	.section	.data.rel.local.DW.ref._ZTINSt10filesystem16filesystem_errorE,"awG",@progbits,DW.ref._ZTINSt10filesystem16filesystem_errorE,comdat
	.align 8
	.type	DW.ref._ZTINSt10filesystem16filesystem_errorE, @object
	.size	DW.ref._ZTINSt10filesystem16filesystem_errorE, 8
DW.ref._ZTINSt10filesystem16filesystem_errorE:
	.quad	_ZTINSt10filesystem16filesystem_errorE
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
