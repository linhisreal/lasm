	.file	"older_locales.cpp"
	.text
#APP
	.globl _ZSt21ios_base_library_initv
#NO_APP
	.section	.text._ZNK1PIwE16do_decimal_pointEv,"axG",@progbits,_ZNK1PIwE16do_decimal_pointEv,comdat
	.align 2
	.p2align 4
	.weak	_ZNK1PIwE16do_decimal_pointEv
	.type	_ZNK1PIwE16do_decimal_pointEv, @function
_ZNK1PIwE16do_decimal_pointEv:
.LFB15033:
	.cfi_startproc
	endbr64
	movl	$44, %eax
	ret
	.cfi_endproc
.LFE15033:
	.size	_ZNK1PIwE16do_decimal_pointEv, .-_ZNK1PIwE16do_decimal_pointEv
	.section	.text._ZNK1PIwE16do_thousands_sepEv,"axG",@progbits,_ZNK1PIwE16do_thousands_sepEv,comdat
	.align 2
	.p2align 4
	.weak	_ZNK1PIwE16do_thousands_sepEv
	.type	_ZNK1PIwE16do_thousands_sepEv, @function
_ZNK1PIwE16do_thousands_sepEv:
.LFB15034:
	.cfi_startproc
	endbr64
	movl	$39, %eax
	ret
	.cfi_endproc
.LFE15034:
	.size	_ZNK1PIwE16do_thousands_sepEv, .-_ZNK1PIwE16do_thousands_sepEv
	.section	.text._ZNK1PIcE16do_decimal_pointEv,"axG",@progbits,_ZNK1PIcE16do_decimal_pointEv,comdat
	.align 2
	.p2align 4
	.weak	_ZNK1PIcE16do_decimal_pointEv
	.type	_ZNK1PIcE16do_decimal_pointEv, @function
_ZNK1PIcE16do_decimal_pointEv:
.LFB15038:
	.cfi_startproc
	endbr64
	movl	$44, %eax
	ret
	.cfi_endproc
.LFE15038:
	.size	_ZNK1PIcE16do_decimal_pointEv, .-_ZNK1PIcE16do_decimal_pointEv
	.section	.text._ZNK1PIcE16do_thousands_sepEv,"axG",@progbits,_ZNK1PIcE16do_thousands_sepEv,comdat
	.align 2
	.p2align 4
	.weak	_ZNK1PIcE16do_thousands_sepEv
	.type	_ZNK1PIcE16do_thousands_sepEv, @function
_ZNK1PIcE16do_thousands_sepEv:
.LFB15039:
	.cfi_startproc
	endbr64
	movl	$39, %eax
	ret
	.cfi_endproc
.LFE15039:
	.size	_ZNK1PIcE16do_thousands_sepEv, .-_ZNK1PIcE16do_thousands_sepEv
	.section	.text._ZN1PIcED2Ev,"axG",@progbits,_ZN1PIcED5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZN1PIcED2Ev
	.type	_ZN1PIcED2Ev, @function
_ZN1PIcED2Ev:
.LFB14834:
	.cfi_startproc
	endbr64
	leaq	16+_ZTV1PIcE(%rip), %rax
	movq	%rax, (%rdi)
	jmp	_ZNSt8numpunctIcED2Ev@PLT
	.cfi_endproc
.LFE14834:
	.size	_ZN1PIcED2Ev, .-_ZN1PIcED2Ev
	.weak	_ZN1PIcED1Ev
	.set	_ZN1PIcED1Ev,_ZN1PIcED2Ev
	.section	.text._ZN1PIcED0Ev,"axG",@progbits,_ZN1PIcED5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZN1PIcED0Ev
	.type	_ZN1PIcED0Ev, @function
_ZN1PIcED0Ev:
.LFB14836:
	.cfi_startproc
	endbr64
	leaq	16+_ZTV1PIcE(%rip), %rax
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movq	%rdi, %rbx
	movq	%rax, (%rdi)
	call	_ZNSt8numpunctIcED2Ev@PLT
	movq	%rbx, %rdi
	movl	$24, %esi
	popq	%rbx
	.cfi_def_cfa_offset 8
	jmp	_ZdlPvm@PLT
	.cfi_endproc
.LFE14836:
	.size	_ZN1PIcED0Ev, .-_ZN1PIcED0Ev
	.section	.text._ZN1PIwED2Ev,"axG",@progbits,_ZN1PIwED5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZN1PIwED2Ev
	.type	_ZN1PIwED2Ev, @function
_ZN1PIwED2Ev:
.LFB14830:
	.cfi_startproc
	endbr64
	leaq	16+_ZTV1PIwE(%rip), %rax
	movq	%rax, (%rdi)
	jmp	_ZNSt8numpunctIwED2Ev@PLT
	.cfi_endproc
.LFE14830:
	.size	_ZN1PIwED2Ev, .-_ZN1PIwED2Ev
	.weak	_ZN1PIwED1Ev
	.set	_ZN1PIwED1Ev,_ZN1PIwED2Ev
	.section	.text._ZN1PIwED0Ev,"axG",@progbits,_ZN1PIwED5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZN1PIwED0Ev
	.type	_ZN1PIwED0Ev, @function
_ZN1PIwED0Ev:
.LFB14832:
	.cfi_startproc
	endbr64
	leaq	16+_ZTV1PIwE(%rip), %rax
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movq	%rdi, %rbx
	movq	%rax, (%rdi)
	call	_ZNSt8numpunctIwED2Ev@PLT
	movq	%rbx, %rdi
	movl	$24, %esi
	popq	%rbx
	.cfi_def_cfa_offset 8
	jmp	_ZdlPvm@PLT
	.cfi_endproc
.LFE14832:
	.size	_ZN1PIwED0Ev, .-_ZN1PIwED0Ev
	.section	.text._ZNK2Up10do_compareEPKcS1_S1_S1_,"axG",@progbits,_ZNK2Up10do_compareEPKcS1_S1_S1_,comdat
	.align 2
	.p2align 4
	.weak	_ZNK2Up10do_compareEPKcS1_S1_S1_
	.type	_ZNK2Up10do_compareEPKcS1_S1_S1_, @function
_ZNK2Up10do_compareEPKcS1_S1_S1_:
.LFB12137:
	.cfi_startproc
	endbr64
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	call	_ZNKSt7collateIcE10do_compareEPKcS2_S2_S2_@PLT
	addq	$8, %rsp
	.cfi_def_cfa_offset 8
	negl	%eax
	ret
	.cfi_endproc
.LFE12137:
	.size	_ZNK2Up10do_compareEPKcS1_S1_S1_, .-_ZNK2Up10do_compareEPKcS1_S1_S1_
	.section	.text._ZN2UpD0Ev,"axG",@progbits,_ZN2UpD5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZN2UpD0Ev
	.type	_ZN2UpD0Ev, @function
_ZN2UpD0Ev:
.LFB14840:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA14840
	endbr64
	leaq	16+_ZTVSt7collateIcE(%rip), %rax
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movq	%rdi, %rbx
	leaq	16(%rdi), %rdi
	movq	%rax, -16(%rdi)
	call	_ZNSt6locale5facet19_S_destroy_c_localeERP15__locale_struct@PLT
	movq	%rbx, %rdi
	call	_ZNSt6locale5facetD2Ev@PLT
	movq	%rbx, %rdi
	movl	$24, %esi
	popq	%rbx
	.cfi_def_cfa_offset 8
	jmp	_ZdlPvm@PLT
	.cfi_endproc
.LFE14840:
	.globl	__gxx_personality_v0
	.section	.gcc_except_table._ZN2UpD0Ev,"aG",@progbits,_ZN2UpD5Ev,comdat
.LLSDA14840:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE14840-.LLSDACSB14840
.LLSDACSB14840:
.LLSDACSE14840:
	.section	.text._ZN2UpD0Ev,"axG",@progbits,_ZN2UpD5Ev,comdat
	.size	_ZN2UpD0Ev, .-_ZN2UpD0Ev
	.text
	.p2align 4
	.type	_ZStlsIcSt11char_traitsIcESaIcEERSt13basic_ostreamIT_T0_ES7_RKSbIS4_S5_T1_E.isra.0, @function
_ZStlsIcSt11char_traitsIcESaIcEERSt13basic_ostreamIT_T0_ES7_RKSbIS4_S5_T1_E.isra.0:
.LFB15478:
	.cfi_startproc
	movq	-24(%rsi), %rdx
	jmp	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
	.cfi_endproc
.LFE15478:
	.size	_ZStlsIcSt11char_traitsIcESaIcEERSt13basic_ostreamIT_T0_ES7_RKSbIS4_S5_T1_E.isra.0, .-_ZStlsIcSt11char_traitsIcESaIcEERSt13basic_ostreamIT_T0_ES7_RKSbIS4_S5_T1_E.isra.0
	.align 2
	.p2align 4
	.type	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0, @function
_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0:
.LFB15480:
	.cfi_startproc
	leaq	_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %rax
	cmpq	%rax, %rdi
	jne	.L23
.L17:
	ret
.L23:
	cmpb	$0, __libc_single_threaded(%rip)
	je	.L20
	movl	16(%rdi), %eax
	leal	-1(%rax), %edx
	movl	%edx, 16(%rdi)
.L21:
	testl	%eax, %eax
	jg	.L17
	movq	8(%rdi), %rax
	leaq	25(%rax), %rsi
	jmp	_ZdlPvm@PLT
.L20:
	orl	$-1, %eax
	lock xaddl	%eax, 16(%rdi)
	jmp	.L21
	.cfi_endproc
.LFE15480:
	.size	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0, .-_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"basic_string::_S_create"
	.text
	.align 2
	.p2align 4
	.type	_ZNSs4_Rep9_S_createEmmRKSaIcE.isra.0, @function
_ZNSs4_Rep9_S_createEmmRKSaIcE.isra.0:
.LFB15483:
	.cfi_startproc
	movabsq	$4611686018427387897, %rax
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	cmpq	%rdi, %rax
	jb	.L36
	movq	%rdi, %rbx
	cmpq	%rdi, %rsi
	jnb	.L35
	leaq	(%rsi,%rsi), %rax
	cmpq	%rax, %rdi
	cmovb	%rax, %rbx
	leaq	57(%rbx), %rax
	cmpq	$4096, %rax
	jbe	.L35
	cmpq	%rbx, %rsi
	jnb	.L35
	andl	$4095, %eax
	addq	$4096, %rbx
	subq	%rax, %rbx
	movabsq	$4611686018427387897, %rax
	cmpq	%rax, %rbx
	cmova	%rax, %rbx
.L35:
	leaq	25(%rbx), %rdi
	call	_Znwm@PLT
	movq	%rbx, 8(%rax)
	movl	$0, 16(%rax)
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L36:
	.cfi_restore_state
	leaq	.LC0(%rip), %rdi
	call	_ZSt20__throw_length_errorPKc@PLT
	.cfi_endproc
.LFE15483:
	.size	_ZNSs4_Rep9_S_createEmmRKSaIcE.isra.0, .-_ZNSs4_Rep9_S_createEmmRKSaIcE.isra.0
	.align 2
	.p2align 4
	.type	_ZNSs12_S_constructIPKcEEPcT_S3_RKSaIcESt20forward_iterator_tag.part.0.isra.0, @function
_ZNSs12_S_constructIPKcEEPcT_S3_RKSaIcESt20forward_iterator_tag.part.0.isra.0:
.LFB15486:
	.cfi_startproc
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	subq	%rdi, %rsi
	movq	%rdi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rsi, %rbp
	xorl	%esi, %esi
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movq	%rbp, %rdi
	call	_ZNSs4_Rep9_S_createEmmRKSaIcE.isra.0
	movq	%rax, %rbx
	leaq	24(%rax), %rcx
	cmpq	$1, %rbp
	je	.L42
	movq	%rcx, %rdi
	movq	%rbp, %rdx
	movq	%r12, %rsi
	call	memcpy@PLT
	movq	%rax, %rcx
	leaq	_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %rax
	cmpq	%rax, %rbx
	jne	.L43
.L37:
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
.L42:
	.cfi_restore_state
	movzbl	(%r12), %eax
	movb	%al, 24(%rbx)
	leaq	_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %rax
	cmpq	%rax, %rbx
	je	.L37
.L43:
	movl	$0, 16(%rbx)
	movq	%rcx, %rax
	movq	%rbp, (%rbx)
	movb	$0, 24(%rbx,%rbp)
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE15486:
	.size	_ZNSs12_S_constructIPKcEEPcT_S3_RKSaIcESt20forward_iterator_tag.part.0.isra.0, .-_ZNSs12_S_constructIPKcEEPcT_S3_RKSaIcESt20forward_iterator_tag.part.0.isra.0
	.section	.text._ZN2UpD2Ev,"axG",@progbits,_ZN2UpD5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZN2UpD2Ev
	.type	_ZN2UpD2Ev, @function
_ZN2UpD2Ev:
.LFB14838:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA14838
	endbr64
	leaq	16+_ZTVSt7collateIcE(%rip), %rax
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movq	%rdi, %rbx
	leaq	16(%rdi), %rdi
	movq	%rax, -16(%rdi)
	call	_ZNSt6locale5facet19_S_destroy_c_localeERP15__locale_struct@PLT
	movq	%rbx, %rdi
	popq	%rbx
	.cfi_def_cfa_offset 8
	jmp	_ZNSt6locale5facetD2Ev@PLT
	.cfi_endproc
.LFE14838:
	.section	.gcc_except_table._ZN2UpD2Ev,"aG",@progbits,_ZN2UpD5Ev,comdat
.LLSDA14838:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE14838-.LLSDACSB14838
.LLSDACSB14838:
.LLSDACSE14838:
	.section	.text._ZN2UpD2Ev,"axG",@progbits,_ZN2UpD5Ev,comdat
	.size	_ZN2UpD2Ev, .-_ZN2UpD2Ev
	.weak	_ZN2UpD1Ev
	.set	_ZN2UpD1Ev,_ZN2UpD2Ev
	.section	.rodata._ZNK1PIcE11do_groupingEv.str1.1,"aMS",@progbits,1
.LC1:
	.string	"\003"
	.section	.text._ZNK1PIcE11do_groupingEv,"axG",@progbits,_ZNK1PIcE11do_groupingEv,comdat
	.align 2
	.p2align 4
	.weak	_ZNK1PIcE11do_groupingEv
	.type	_ZNK1PIcE11do_groupingEv, @function
_ZNK1PIcE11do_groupingEv:
.LFB15040:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	leaq	1+.LC1(%rip), %rsi
	movq	%rdi, %rbx
	leaq	-1(%rsi), %rdi
	call	_ZNSs12_S_constructIPKcEEPcT_S3_RKSaIcESt20forward_iterator_tag.part.0.isra.0
	movq	%rax, (%rbx)
	movq	%rbx, %rax
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE15040:
	.size	_ZNK1PIcE11do_groupingEv, .-_ZNK1PIcE11do_groupingEv
	.section	.text._ZNK1PIwE11do_groupingEv,"axG",@progbits,_ZNK1PIwE11do_groupingEv,comdat
	.align 2
	.p2align 4
	.weak	_ZNK1PIwE11do_groupingEv
	.type	_ZNK1PIwE11do_groupingEv, @function
_ZNK1PIwE11do_groupingEv:
.LFB15035:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	leaq	1+.LC1(%rip), %rsi
	movq	%rdi, %rbx
	leaq	-1(%rsi), %rdi
	call	_ZNSs12_S_constructIPKcEEPcT_S3_RKSaIcESt20forward_iterator_tag.part.0.isra.0
	movq	%rax, (%rbx)
	movq	%rbx, %rax
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE15035:
	.size	_ZNK1PIwE11do_groupingEv, .-_ZNK1PIwE11do_groupingEv
	.section	.text._ZNK1PIcE11do_truenameEv,"axG",@progbits,_ZNK1PIcE11do_truenameEv,comdat
	.align 2
	.p2align 4
	.weak	_ZNK1PIcE11do_truenameEv
	.type	_ZNK1PIcE11do_truenameEv, @function
_ZNK1PIcE11do_truenameEv:
.LFB15041:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movq	%rdi, %rbx
	movl	$28, %edi
	call	_Znwm@PLT
	movl	$31097, %ecx
	movw	%cx, 24(%rax)
	leaq	24(%rax), %rdx
	leaq	_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %rcx
	movq	$3, 8(%rax)
	movl	$0, 16(%rax)
	movb	$121, 2(%rdx)
	cmpq	%rcx, %rax
	jne	.L53
.L51:
	movq	%rbx, %rax
	movq	%rdx, (%rbx)
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L53:
	.cfi_restore_state
	movq	$3, (%rax)
	movb	$0, 27(%rax)
	jmp	.L51
	.cfi_endproc
.LFE15041:
	.size	_ZNK1PIcE11do_truenameEv, .-_ZNK1PIcE11do_truenameEv
	.section	.text._ZNK1PIwE11do_truenameEv,"axG",@progbits,_ZNK1PIwE11do_truenameEv,comdat
	.align 2
	.p2align 4
	.weak	_ZNK1PIwE11do_truenameEv
	.type	_ZNK1PIwE11do_truenameEv, @function
_ZNK1PIwE11do_truenameEv:
.LFB15036:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movq	%rdi, %rbp
	movl	$40, %edi
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	call	_Znwm@PLT
	movl	$3, %edx
	movl	$121, %esi
	movq	$3, 8(%rax)
	leaq	24(%rax), %r12
	movq	%rax, %rbx
	movl	$0, 16(%rax)
	movq	%r12, %rdi
	call	wmemset@PLT
	leaq	_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE(%rip), %rax
	cmpq	%rax, %rbx
	jne	.L57
.L55:
	movq	%r12, 0(%rbp)
	movq	%rbp, %rax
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
.L57:
	.cfi_restore_state
	movl	$0, 16(%rbx)
	movq	$3, (%rbx)
	movl	$0, 36(%rbx)
	jmp	.L55
	.cfi_endproc
.LFE15036:
	.size	_ZNK1PIwE11do_truenameEv, .-_ZNK1PIwE11do_truenameEv
	.section	.text._ZNSt6locale5_Impl19_M_remove_referenceEv,"axG",@progbits,_ZNSt6locale5_Impl19_M_remove_referenceEv,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt6locale5_Impl19_M_remove_referenceEv
	.type	_ZNSt6locale5_Impl19_M_remove_referenceEv, @function
_ZNSt6locale5_Impl19_M_remove_referenceEv:
.LFB3526:
	.cfi_startproc
	endbr64
	cmpb	$0, __libc_single_threaded(%rip)
	je	.L59
	movl	(%rdi), %eax
	leal	-1(%rax), %edx
	movl	%edx, (%rdi)
	cmpl	$1, %eax
	je	.L65
.L58:
	ret
	.p2align 4,,10
	.p2align 3
.L59:
	movl	$-1, %eax
	lock xaddl	%eax, (%rdi)
	cmpl	$1, %eax
	jne	.L58
.L65:
	subq	$24, %rsp
	.cfi_def_cfa_offset 32
	movq	%rdi, 8(%rsp)
	call	_ZNSt6locale5_ImplD1Ev@PLT
	movq	8(%rsp), %rdi
	movl	$40, %esi
	addq	$24, %rsp
	.cfi_def_cfa_offset 8
	jmp	_ZdlPvm@PLT
	.cfi_endproc
.LFE3526:
	.size	_ZNSt6locale5_Impl19_M_remove_referenceEv, .-_ZNSt6locale5_Impl19_M_remove_referenceEv
	.section	.text._ZNSbIwSt11char_traitsIwESaIwEED2Ev,"axG",@progbits,_ZNSbIwSt11char_traitsIwESaIwEED5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZNSbIwSt11char_traitsIwESaIwEED2Ev
	.type	_ZNSbIwSt11char_traitsIwESaIwEED2Ev, @function
_ZNSbIwSt11char_traitsIwESaIwEED2Ev:
.LFB12398:
	.cfi_startproc
	endbr64
	movq	(%rdi), %rax
	leaq	_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE(%rip), %rdx
	leaq	-24(%rax), %rdi
	cmpq	%rdx, %rdi
	jne	.L72
.L66:
	ret
	.p2align 4,,10
	.p2align 3
.L72:
	cmpb	$0, __libc_single_threaded(%rip)
	je	.L69
	movl	-8(%rax), %edx
	leal	-1(%rdx), %ecx
	movl	%ecx, -8(%rax)
.L70:
	testl	%edx, %edx
	jg	.L66
	movq	-16(%rax), %rax
	leaq	28(,%rax,4), %rsi
	jmp	_ZdlPvm@PLT
	.p2align 4,,10
	.p2align 3
.L69:
	movl	$-1, %edx
	lock xaddl	%edx, -8(%rax)
	jmp	.L70
	.cfi_endproc
.LFE12398:
	.size	_ZNSbIwSt11char_traitsIwESaIwEED2Ev, .-_ZNSbIwSt11char_traitsIwESaIwEED2Ev
	.weak	_ZNSbIwSt11char_traitsIwESaIwEED1Ev
	.set	_ZNSbIwSt11char_traitsIwESaIwEED1Ev,_ZNSbIwSt11char_traitsIwESaIwEED2Ev
	.section	.rodata._ZNSsC2ISaIcEEEPKcRKS0_.str1.8,"aMS",@progbits,1
	.align 8
.LC2:
	.string	"basic_string::_S_construct null not valid"
	.section	.text._ZNSsC2ISaIcEEEPKcRKS0_,"axG",@progbits,_ZNSsC5ISaIcEEEPKcRKS0_,comdat
	.align 2
	.p2align 4
	.weak	_ZNSsC2ISaIcEEEPKcRKS0_
	.type	_ZNSsC2ISaIcEEEPKcRKS0_, @function
_ZNSsC2ISaIcEEEPKcRKS0_:
.LFB12469:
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
	testq	%rsi, %rsi
	je	.L74
	movq	%rdi, %rbp
	movq	%rsi, %rdi
	movq	%rsi, %rbx
	call	strlen@PLT
	leaq	(%rbx,%rax), %rsi
	leaq	24+_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %rax
	cmpq	%rsi, %rbx
	jne	.L78
	movq	%rax, 0(%rbp)
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L78:
	.cfi_restore_state
	movq	%rbx, %rdi
	call	_ZNSs12_S_constructIPKcEEPcT_S3_RKSaIcESt20forward_iterator_tag.part.0.isra.0
	movq	%rax, 0(%rbp)
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
.L74:
	.cfi_restore_state
	leaq	.LC2(%rip), %rdi
	call	_ZSt19__throw_logic_errorPKc@PLT
	.cfi_endproc
.LFE12469:
	.size	_ZNSsC2ISaIcEEEPKcRKS0_, .-_ZNSsC2ISaIcEEEPKcRKS0_
	.weak	_ZNSsC1ISaIcEEEPKcRKS0_
	.set	_ZNSsC1ISaIcEEEPKcRKS0_,_ZNSsC2ISaIcEEEPKcRKS0_
	.section	.text._ZNSs4swapERSs,"axG",@progbits,_ZNSs4swapERSs,comdat
	.align 2
	.p2align 4
	.weak	_ZNSs4swapERSs
	.type	_ZNSs4swapERSs, @function
_ZNSs4swapERSs:
.LFB13003:
	.cfi_startproc
	endbr64
	movq	(%rdi), %rax
	movl	-8(%rax), %edx
	testl	%edx, %edx
	jns	.L80
	movl	$0, -8(%rax)
.L80:
	movq	(%rsi), %rdx
	movl	-8(%rdx), %ecx
	testl	%ecx, %ecx
	jns	.L82
	movl	$0, -8(%rdx)
.L82:
	movq	%rdx, (%rdi)
	movq	%rax, (%rsi)
	ret
	.cfi_endproc
.LFE13003:
	.size	_ZNSs4swapERSs, .-_ZNSs4swapERSs
	.section	.text._ZNSt6localeC2I1PIcEEERKS_PT_,"axG",@progbits,_ZNSt6localeC5I1PIcEEERKS_PT_,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt6localeC2I1PIcEEERKS_PT_
	.type	_ZNSt6localeC2I1PIcEEERKS_PT_, @function
_ZNSt6localeC2I1PIcEEERKS_PT_:
.LFB13042:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA13042
	endbr64
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	movq	%rsi, %r13
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	movq	%rdx, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	movq	%rdi, %rbp
	movl	$40, %edi
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	subq	$8, %rsp
	.cfi_def_cfa_offset 48
.LEHB0:
	call	_Znwm@PLT
.LEHE0:
	movq	0(%r13), %rsi
	movl	$1, %edx
	movq	%rax, %rdi
	movq	%rax, %rbx
.LEHB1:
	call	_ZNSt6locale5_ImplC1ERKS0_m@PLT
.LEHE1:
	movq	%rbx, 0(%rbp)
	movq	%r12, %rdx
	leaq	_ZNSt8numpunctIcE2idE(%rip), %rsi
	movq	%rbx, %rdi
.LEHB2:
	call	_ZNSt6locale5_Impl16_M_install_facetEPKNS_2idEPKNS_5facetE@PLT
.LEHE2:
	movq	0(%rbp), %rax
	movq	32(%rax), %rax
	movq	(%rax), %rdi
	testq	%rdi, %rdi
	je	.L84
	call	_ZdaPv@PLT
	movq	0(%rbp), %rax
	movq	32(%rax), %rax
.L84:
	movq	$0, (%rax)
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
.L88:
	.cfi_restore_state
	endbr64
	movq	%rax, %rbp
	jmp	.L85
.L89:
	endbr64
	movq	%rax, %rdi
	jmp	.L86
.L85:
	movq	%rbx, %rdi
	movl	$40, %esi
	call	_ZdlPvm@PLT
	movq	%rbp, %rdi
.LEHB3:
	call	_Unwind_Resume@PLT
.LEHE3:
.L86:
	call	__cxa_begin_catch@PLT
	movq	0(%rbp), %rdi
	call	_ZNSt6locale5_Impl19_M_remove_referenceEv
.LEHB4:
	call	__cxa_rethrow@PLT
.LEHE4:
.L90:
	endbr64
	movq	%rax, %rbx
.L87:
	call	__cxa_end_catch@PLT
	movq	%rbx, %rdi
.LEHB5:
	call	_Unwind_Resume@PLT
.LEHE5:
	.cfi_endproc
.LFE13042:
	.section	.gcc_except_table._ZNSt6localeC2I1PIcEEERKS_PT_,"aG",@progbits,_ZNSt6localeC5I1PIcEEERKS_PT_,comdat
	.align 4
.LLSDA13042:
	.byte	0xff
	.byte	0x9b
	.uleb128 .LLSDATT13042-.LLSDATTD13042
.LLSDATTD13042:
	.byte	0x1
	.uleb128 .LLSDACSE13042-.LLSDACSB13042
.LLSDACSB13042:
	.uleb128 .LEHB0-.LFB13042
	.uleb128 .LEHE0-.LEHB0
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB1-.LFB13042
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L88-.LFB13042
	.uleb128 0
	.uleb128 .LEHB2-.LFB13042
	.uleb128 .LEHE2-.LEHB2
	.uleb128 .L89-.LFB13042
	.uleb128 0x1
	.uleb128 .LEHB3-.LFB13042
	.uleb128 .LEHE3-.LEHB3
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB4-.LFB13042
	.uleb128 .LEHE4-.LEHB4
	.uleb128 .L90-.LFB13042
	.uleb128 0
	.uleb128 .LEHB5-.LFB13042
	.uleb128 .LEHE5-.LEHB5
	.uleb128 0
	.uleb128 0
.LLSDACSE13042:
	.byte	0x1
	.byte	0
	.align 4
	.long	0

.LLSDATT13042:
	.section	.text._ZNSt6localeC2I1PIcEEERKS_PT_,"axG",@progbits,_ZNSt6localeC5I1PIcEEERKS_PT_,comdat
	.size	_ZNSt6localeC2I1PIcEEERKS_PT_, .-_ZNSt6localeC2I1PIcEEERKS_PT_
	.weak	_ZNSt6localeC1I1PIcEEERKS_PT_
	.set	_ZNSt6localeC1I1PIcEEERKS_PT_,_ZNSt6localeC2I1PIcEEERKS_PT_
	.section	.text._ZNSt6localeC2I1PIwEEERKS_PT_,"axG",@progbits,_ZNSt6localeC5I1PIwEEERKS_PT_,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt6localeC2I1PIwEEERKS_PT_
	.type	_ZNSt6localeC2I1PIwEEERKS_PT_, @function
_ZNSt6localeC2I1PIwEEERKS_PT_:
.LFB13080:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA13080
	endbr64
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	movq	%rsi, %r13
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	movq	%rdx, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	movq	%rdi, %rbp
	movl	$40, %edi
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	subq	$8, %rsp
	.cfi_def_cfa_offset 48
.LEHB6:
	call	_Znwm@PLT
.LEHE6:
	movq	0(%r13), %rsi
	movl	$1, %edx
	movq	%rax, %rdi
	movq	%rax, %rbx
.LEHB7:
	call	_ZNSt6locale5_ImplC1ERKS0_m@PLT
.LEHE7:
	movq	%rbx, 0(%rbp)
	movq	%r12, %rdx
	leaq	_ZNSt8numpunctIwE2idE(%rip), %rsi
	movq	%rbx, %rdi
.LEHB8:
	call	_ZNSt6locale5_Impl16_M_install_facetEPKNS_2idEPKNS_5facetE@PLT
.LEHE8:
	movq	0(%rbp), %rax
	movq	32(%rax), %rax
	movq	(%rax), %rdi
	testq	%rdi, %rdi
	je	.L97
	call	_ZdaPv@PLT
	movq	0(%rbp), %rax
	movq	32(%rax), %rax
.L97:
	movq	$0, (%rax)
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
.L101:
	.cfi_restore_state
	endbr64
	movq	%rax, %rbp
	jmp	.L98
.L102:
	endbr64
	movq	%rax, %rdi
	jmp	.L99
.L98:
	movq	%rbx, %rdi
	movl	$40, %esi
	call	_ZdlPvm@PLT
	movq	%rbp, %rdi
.LEHB9:
	call	_Unwind_Resume@PLT
.LEHE9:
.L99:
	call	__cxa_begin_catch@PLT
	movq	0(%rbp), %rdi
	call	_ZNSt6locale5_Impl19_M_remove_referenceEv
.LEHB10:
	call	__cxa_rethrow@PLT
.LEHE10:
.L103:
	endbr64
	movq	%rax, %rbx
.L100:
	call	__cxa_end_catch@PLT
	movq	%rbx, %rdi
.LEHB11:
	call	_Unwind_Resume@PLT
.LEHE11:
	.cfi_endproc
.LFE13080:
	.section	.gcc_except_table._ZNSt6localeC2I1PIwEEERKS_PT_,"aG",@progbits,_ZNSt6localeC5I1PIwEEERKS_PT_,comdat
	.align 4
.LLSDA13080:
	.byte	0xff
	.byte	0x9b
	.uleb128 .LLSDATT13080-.LLSDATTD13080
.LLSDATTD13080:
	.byte	0x1
	.uleb128 .LLSDACSE13080-.LLSDACSB13080
.LLSDACSB13080:
	.uleb128 .LEHB6-.LFB13080
	.uleb128 .LEHE6-.LEHB6
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB7-.LFB13080
	.uleb128 .LEHE7-.LEHB7
	.uleb128 .L101-.LFB13080
	.uleb128 0
	.uleb128 .LEHB8-.LFB13080
	.uleb128 .LEHE8-.LEHB8
	.uleb128 .L102-.LFB13080
	.uleb128 0x1
	.uleb128 .LEHB9-.LFB13080
	.uleb128 .LEHE9-.LEHB9
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB10-.LFB13080
	.uleb128 .LEHE10-.LEHB10
	.uleb128 .L103-.LFB13080
	.uleb128 0
	.uleb128 .LEHB11-.LFB13080
	.uleb128 .LEHE11-.LEHB11
	.uleb128 0
	.uleb128 0
.LLSDACSE13080:
	.byte	0x1
	.byte	0
	.align 4
	.long	0

.LLSDATT13080:
	.section	.text._ZNSt6localeC2I1PIwEEERKS_PT_,"axG",@progbits,_ZNSt6localeC5I1PIwEEERKS_PT_,comdat
	.size	_ZNSt6localeC2I1PIwEEERKS_PT_, .-_ZNSt6localeC2I1PIwEEERKS_PT_
	.weak	_ZNSt6localeC1I1PIwEEERKS_PT_
	.set	_ZNSt6localeC1I1PIwEEERKS_PT_,_ZNSt6localeC2I1PIwEEERKS_PT_
	.section	.text._ZNSt6localeC2I2UpEERKS_PT_,"axG",@progbits,_ZNSt6localeC5I2UpEERKS_PT_,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt6localeC2I2UpEERKS_PT_
	.type	_ZNSt6localeC2I2UpEERKS_PT_, @function
_ZNSt6localeC2I2UpEERKS_PT_:
.LFB13095:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA13095
	endbr64
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	movq	%rsi, %r13
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	movq	%rdx, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	movq	%rdi, %rbp
	movl	$40, %edi
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	subq	$8, %rsp
	.cfi_def_cfa_offset 48
.LEHB12:
	call	_Znwm@PLT
.LEHE12:
	movq	0(%r13), %rsi
	movl	$1, %edx
	movq	%rax, %rdi
	movq	%rax, %rbx
.LEHB13:
	call	_ZNSt6locale5_ImplC1ERKS0_m@PLT
.LEHE13:
	movq	%rbx, 0(%rbp)
	movq	%r12, %rdx
	leaq	_ZNSt7collateIcE2idE(%rip), %rsi
	movq	%rbx, %rdi
.LEHB14:
	call	_ZNSt6locale5_Impl16_M_install_facetEPKNS_2idEPKNS_5facetE@PLT
.LEHE14:
	movq	0(%rbp), %rax
	movq	32(%rax), %rax
	movq	(%rax), %rdi
	testq	%rdi, %rdi
	je	.L110
	call	_ZdaPv@PLT
	movq	0(%rbp), %rax
	movq	32(%rax), %rax
.L110:
	movq	$0, (%rax)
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
.L114:
	.cfi_restore_state
	endbr64
	movq	%rax, %rbp
	jmp	.L111
.L115:
	endbr64
	movq	%rax, %rdi
	jmp	.L112
.L111:
	movq	%rbx, %rdi
	movl	$40, %esi
	call	_ZdlPvm@PLT
	movq	%rbp, %rdi
.LEHB15:
	call	_Unwind_Resume@PLT
.LEHE15:
.L112:
	call	__cxa_begin_catch@PLT
	movq	0(%rbp), %rdi
	call	_ZNSt6locale5_Impl19_M_remove_referenceEv
.LEHB16:
	call	__cxa_rethrow@PLT
.LEHE16:
.L116:
	endbr64
	movq	%rax, %rbx
.L113:
	call	__cxa_end_catch@PLT
	movq	%rbx, %rdi
.LEHB17:
	call	_Unwind_Resume@PLT
.LEHE17:
	.cfi_endproc
.LFE13095:
	.section	.gcc_except_table._ZNSt6localeC2I2UpEERKS_PT_,"aG",@progbits,_ZNSt6localeC5I2UpEERKS_PT_,comdat
	.align 4
.LLSDA13095:
	.byte	0xff
	.byte	0x9b
	.uleb128 .LLSDATT13095-.LLSDATTD13095
.LLSDATTD13095:
	.byte	0x1
	.uleb128 .LLSDACSE13095-.LLSDACSB13095
.LLSDACSB13095:
	.uleb128 .LEHB12-.LFB13095
	.uleb128 .LEHE12-.LEHB12
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB13-.LFB13095
	.uleb128 .LEHE13-.LEHB13
	.uleb128 .L114-.LFB13095
	.uleb128 0
	.uleb128 .LEHB14-.LFB13095
	.uleb128 .LEHE14-.LEHB14
	.uleb128 .L115-.LFB13095
	.uleb128 0x1
	.uleb128 .LEHB15-.LFB13095
	.uleb128 .LEHE15-.LEHB15
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB16-.LFB13095
	.uleb128 .LEHE16-.LEHB16
	.uleb128 .L116-.LFB13095
	.uleb128 0
	.uleb128 .LEHB17-.LFB13095
	.uleb128 .LEHE17-.LEHB17
	.uleb128 0
	.uleb128 0
.LLSDACSE13095:
	.byte	0x1
	.byte	0
	.align 4
	.long	0

.LLSDATT13095:
	.section	.text._ZNSt6localeC2I2UpEERKS_PT_,"axG",@progbits,_ZNSt6localeC5I2UpEERKS_PT_,comdat
	.size	_ZNSt6localeC2I2UpEERKS_PT_, .-_ZNSt6localeC2I2UpEERKS_PT_
	.weak	_ZNSt6localeC1I2UpEERKS_PT_
	.set	_ZNSt6localeC1I2UpEERKS_PT_,_ZNSt6localeC2I2UpEERKS_PT_
	.section	.rodata._ZNSt6vectorISsSaISsEEC2ESt16initializer_listISsERKS0_.str1.8,"aMS",@progbits,1
	.align 8
.LC3:
	.string	"cannot create std::vector larger than max_size()"
	.section	.text._ZNSt6vectorISsSaISsEEC2ESt16initializer_listISsERKS0_,"axG",@progbits,_ZNSt6vectorISsSaISsEEC5ESt16initializer_listISsERKS0_,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt6vectorISsSaISsEEC2ESt16initializer_listISsERKS0_
	.type	_ZNSt6vectorISsSaISsEEC2ESt16initializer_listISsERKS0_, @function
_ZNSt6vectorISsSaISsEEC2ESt16initializer_listISsERKS0_:
.LFB13106:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA13106
	endbr64
	movabsq	$9223372036854775800, %rax
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pxor	%xmm0, %xmm0
	movq	%rdi, %r15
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
	leaq	0(,%rdx,8), %rbx
	leaq	(%rsi,%rbx), %r13
	subq	$24, %rsp
	.cfi_def_cfa_offset 80
	movq	$0, 16(%rdi)
	movups	%xmm0, (%rdi)
	cmpq	%rbx, %rax
	jb	.L158
	testq	%rbx, %rbx
	je	.L124
	movq	%rbx, %rdi
	movq	%rsi, %r12
	movq	%rsi, %rbp
.LEHB18:
	call	_Znwm@PLT
.LEHE18:
	addq	%rax, %rbx
	movq	%rax, 8(%rsp)
	movq	%rax, (%r15)
	movq	%rbx, 16(%r15)
	cmpq	%r13, %r12
	je	.L145
	movq	%rax, %r12
	leaq	_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %r14
	.p2align 4,,10
	.p2align 3
.L133:
	movq	0(%rbp), %rbx
	movl	-8(%rbx), %eax
	leaq	-24(%rbx), %rdx
	testl	%eax, %eax
	js	.L126
	cmpq	%r14, %rdx
	jne	.L159
.L127:
	movq	%rbx, %rdi
	.p2align 4,,10
	.p2align 3
.L129:
	addq	$8, %rbp
	movq	%rdi, (%r12)
	addq	$8, %r12
	cmpq	%rbp, %r13
	jne	.L133
.L125:
	movq	%r12, 8(%r15)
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
.L126:
	.cfi_restore_state
	movq	-16(%rbx), %rsi
	movq	-24(%rbx), %rdi
.LEHB19:
	call	_ZNSs4_Rep9_S_createEmmRKSaIcE.isra.0
.LEHE19:
	movq	-24(%rbx), %rdx
	movq	%rax, %rcx
	leaq	24(%rax), %rdi
	testq	%rdx, %rdx
	je	.L130
	cmpq	$1, %rdx
	je	.L160
	movq	%rbx, %rsi
	movq	%rax, (%rsp)
	call	memcpy@PLT
	movq	-24(%rbx), %rdx
	movq	(%rsp), %rcx
	movq	%rax, %rdi
.L130:
	cmpq	%r14, %rcx
	je	.L129
	movl	$0, 16(%rcx)
	movq	%rdx, (%rcx)
	movb	$0, 24(%rcx,%rdx)
	jmp	.L129
	.p2align 4,,10
	.p2align 3
.L160:
	movzbl	(%rbx), %eax
	movb	%al, 24(%rcx)
	movq	-24(%rbx), %rdx
	jmp	.L130
	.p2align 4,,10
	.p2align 3
.L159:
	cmpb	$0, __libc_single_threaded(%rip)
	je	.L128
	addl	$1, -8(%rbx)
	jmp	.L127
	.p2align 4,,10
	.p2align 3
.L128:
	lock addl	$1, -8(%rbx)
	jmp	.L127
	.p2align 4,,10
	.p2align 3
.L124:
	movq	$0, (%rdi)
	xorl	%r12d, %r12d
	movq	$0, 16(%rdi)
	jmp	.L125
.L158:
	leaq	.LC3(%rip), %rdi
.LEHB20:
	call	_ZSt20__throw_length_errorPKc@PLT
.LEHE20:
.L145:
	movq	8(%rsp), %r12
	jmp	.L125
.L148:
	endbr64
	movq	%rax, %rdi
	jmp	.L134
.L146:
	endbr64
	movq	%rax, %rbx
	jmp	.L143
.L134:
	call	__cxa_begin_catch@PLT
	leaq	_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %rbx
.L135:
	cmpq	%r12, 8(%rsp)
	je	.L161
	movq	8(%rsp), %rax
	movq	(%rax), %rax
	leaq	-24(%rax), %rdi
	cmpq	%rbx, %rdi
	je	.L137
	cmpb	$0, __libc_single_threaded(%rip)
	leaq	-8(%rax), %rcx
	je	.L138
	movl	-8(%rax), %edx
	leal	-1(%rdx), %ecx
	movl	%ecx, -8(%rax)
.L139:
	testl	%edx, %edx
	jg	.L137
	movq	-16(%rax), %rsi
	addq	$25, %rsi
	call	_ZdlPvm@PLT
.L137:
	addq	$8, 8(%rsp)
	jmp	.L135
.L142:
	call	__cxa_end_catch@PLT
.L143:
	movq	(%r15), %rdi
	movq	16(%r15), %rsi
	subq	%rdi, %rsi
	testq	%rdi, %rdi
	je	.L144
	call	_ZdlPvm@PLT
.L144:
	movq	%rbx, %rdi
.LEHB21:
	call	_Unwind_Resume@PLT
.LEHE21:
.L161:
.LEHB22:
	call	__cxa_rethrow@PLT
.LEHE22:
.L147:
	endbr64
	movq	%rax, %rbx
	jmp	.L142
.L138:
	orl	$-1, %edx
	lock xaddl	%edx, (%rcx)
	jmp	.L139
	.cfi_endproc
.LFE13106:
	.section	.gcc_except_table._ZNSt6vectorISsSaISsEEC2ESt16initializer_listISsERKS0_,"aG",@progbits,_ZNSt6vectorISsSaISsEEC5ESt16initializer_listISsERKS0_,comdat
	.align 4
.LLSDA13106:
	.byte	0xff
	.byte	0x9b
	.uleb128 .LLSDATT13106-.LLSDATTD13106
.LLSDATTD13106:
	.byte	0x1
	.uleb128 .LLSDACSE13106-.LLSDACSB13106
.LLSDACSB13106:
	.uleb128 .LEHB18-.LFB13106
	.uleb128 .LEHE18-.LEHB18
	.uleb128 .L146-.LFB13106
	.uleb128 0
	.uleb128 .LEHB19-.LFB13106
	.uleb128 .LEHE19-.LEHB19
	.uleb128 .L148-.LFB13106
	.uleb128 0x1
	.uleb128 .LEHB20-.LFB13106
	.uleb128 .LEHE20-.LEHB20
	.uleb128 .L146-.LFB13106
	.uleb128 0
	.uleb128 .LEHB21-.LFB13106
	.uleb128 .LEHE21-.LEHB21
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB22-.LFB13106
	.uleb128 .LEHE22-.LEHB22
	.uleb128 .L147-.LFB13106
	.uleb128 0
.LLSDACSE13106:
	.byte	0x1
	.byte	0
	.align 4
	.long	0

.LLSDATT13106:
	.section	.text._ZNSt6vectorISsSaISsEEC2ESt16initializer_listISsERKS0_,"axG",@progbits,_ZNSt6vectorISsSaISsEEC5ESt16initializer_listISsERKS0_,comdat
	.size	_ZNSt6vectorISsSaISsEEC2ESt16initializer_listISsERKS0_, .-_ZNSt6vectorISsSaISsEEC2ESt16initializer_listISsERKS0_
	.weak	_ZNSt6vectorISsSaISsEEC1ESt16initializer_listISsERKS0_
	.set	_ZNSt6vectorISsSaISsEEC1ESt16initializer_listISsERKS0_,_ZNSt6vectorISsSaISsEEC2ESt16initializer_listISsERKS0_
	.section	.text._ZNSt6vectorISsSaISsEED2Ev,"axG",@progbits,_ZNSt6vectorISsSaISsEED5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt6vectorISsSaISsEED2Ev
	.type	_ZNSt6vectorISsSaISsEED2Ev, @function
_ZNSt6vectorISsSaISsEED2Ev:
.LFB13109:
	.cfi_startproc
	endbr64
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	movq	%rdi, %r13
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
	movq	8(%rdi), %rbp
	movq	(%rdi), %rbx
	cmpq	%rbx, %rbp
	je	.L163
	leaq	_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %r12
	.p2align 4,,10
	.p2align 3
.L169:
	movq	(%rbx), %rax
	leaq	-24(%rax), %rdi
	cmpq	%r12, %rdi
	jne	.L173
.L165:
	addq	$8, %rbx
	cmpq	%rbx, %rbp
	jne	.L169
	movq	0(%r13), %rbx
.L163:
	testq	%rbx, %rbx
	je	.L162
	movq	16(%r13), %rsi
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	movq	%rbx, %rdi
	subq	%rbx, %rsi
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	jmp	_ZdlPvm@PLT
	.p2align 4,,10
	.p2align 3
.L173:
	.cfi_restore_state
	cmpb	$0, __libc_single_threaded(%rip)
	je	.L166
	movl	-8(%rax), %edx
	leal	-1(%rdx), %ecx
	movl	%ecx, -8(%rax)
.L167:
	testl	%edx, %edx
	jg	.L165
	movq	-16(%rax), %rsi
	addq	$25, %rsi
	call	_ZdlPvm@PLT
	jmp	.L165
	.p2align 4,,10
	.p2align 3
.L162:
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
.L166:
	.cfi_restore_state
	movl	$-1, %edx
	lock xaddl	%edx, -8(%rax)
	jmp	.L167
	.cfi_endproc
.LFE13109:
	.size	_ZNSt6vectorISsSaISsEED2Ev, .-_ZNSt6vectorISsSaISsEED2Ev
	.weak	_ZNSt6vectorISsSaISsEED1Ev
	.set	_ZNSt6vectorISsSaISsEED1Ev,_ZNSt6vectorISsSaISsEED2Ev
	.section	.text._ZNSbIwSt11char_traitsIwESaIwEE12_M_leak_hardEv,"axG",@progbits,_ZNSbIwSt11char_traitsIwESaIwEE12_M_leak_hardEv,comdat
	.align 2
	.p2align 4
	.weak	_ZNSbIwSt11char_traitsIwESaIwEE12_M_leak_hardEv
	.type	_ZNSbIwSt11char_traitsIwESaIwEE12_M_leak_hardEv, @function
_ZNSbIwSt11char_traitsIwESaIwEE12_M_leak_hardEv:
.LFB14070:
	.cfi_startproc
	endbr64
	pushq	%r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	pushq	%r13
	.cfi_def_cfa_offset 24
	.cfi_offset 13, -24
	pushq	%r12
	.cfi_def_cfa_offset 32
	.cfi_offset 12, -32
	pushq	%rbp
	.cfi_def_cfa_offset 40
	.cfi_offset 6, -40
	pushq	%rbx
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -48
	movq	(%rdi), %rbx
	cmpq	$0, -24(%rbx)
	jne	.L208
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
.L208:
	.cfi_restore_state
	cmpb	$0, __libc_single_threaded(%rip)
	movq	%rdi, %rbp
	je	.L209
	movl	-8(%rbx), %edx
	testl	%edx, %edx
	setg	%al
.L177:
	testb	%al, %al
	jne	.L210
.L199:
	movl	$-1, -8(%rbx)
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
.L209:
	.cfi_restore_state
	movl	-8(%rbx), %eax
	testl	%eax, %eax
	movq	(%rdi), %rbx
	setg	%al
	jmp	.L177
.L210:
	movq	-24(%rbx), %r14
	movq	-16(%rbx), %rax
	cmpq	%r14, %rax
	jb	.L178
	cmpb	$0, __libc_single_threaded(%rip)
	je	.L211
	movl	-8(%rbx), %eax
	testl	%eax, %eax
	setg	%al
.L180:
	testb	%al, %al
	je	.L212
	movabsq	$1152921504606846974, %rdx
	movq	-16(%rbx), %rax
	cmpq	%r14, %rdx
	jb	.L194
	cmpq	%r14, %rax
	jb	.L182
	leaq	28(,%r14,4), %r13
	movq	%r13, %rdi
	call	_Znwm@PLT
	movq	%r14, 8(%rax)
	movq	%rax, %r12
	movl	$0, 16(%rax)
	testq	%r14, %r14
	jne	.L183
	movq	0(%rbp), %rsi
	leaq	24(%rax), %rbx
.L184:
	leaq	-24(%rsi), %rdi
	leaq	_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE(%rip), %r13
	cmpq	%r13, %rdi
	jne	.L213
.L189:
	movq	%rbx, 0(%rbp)
.L195:
	cmpq	%r13, %r12
	je	.L199
	movl	$0, -8(%rbx)
	movq	%r14, -24(%rbx)
	movl	$0, (%rbx,%r14,4)
	jmp	.L199
.L212:
	leaq	-24(%rbx), %r12
	leaq	_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE(%rip), %r13
	jmp	.L195
	.p2align 4,,10
	.p2align 3
.L178:
	movabsq	$1152921504606846974, %rdx
	cmpq	%r14, %rdx
	jb	.L194
.L182:
	leaq	(%rax,%rax), %rbx
	cmpq	%r14, %rbx
	cmovb	%r14, %rbx
	leaq	28(,%rbx,4), %r13
	leaq	32(%r13), %rdx
	cmpq	$4096, %rdx
	jbe	.L185
	cmpq	%rbx, %rax
	jnb	.L185
	andl	$4095, %edx
	movl	$4096, %eax
	subq	%rdx, %rax
	shrq	$2, %rax
	addq	%rax, %rbx
	movabsq	$1152921504606846974, %rax
	cmpq	%rax, %rbx
	cmova	%rax, %rbx
	leaq	28(,%rbx,4), %r13
.L186:
	movq	%r13, %rdi
	call	_Znwm@PLT
	movq	%rbx, 8(%rax)
	movq	%rax, %r12
	movl	$0, 16(%rax)
.L183:
	movq	0(%rbp), %rsi
	leaq	24(%r12), %rbx
	cmpq	$1, %r14
	jne	.L187
	movl	(%rsi), %eax
	movl	%eax, 24(%r12)
	jmp	.L184
	.p2align 4,,10
	.p2align 3
.L187:
	leaq	-24(%r13), %rcx
	movq	%r14, %rdx
	movq	%rbx, %rdi
	shrq	$2, %rcx
	call	__wmemcpy_chk@PLT
	movq	0(%rbp), %rsi
	jmp	.L184
.L185:
	testq	%r13, %r13
	jns	.L186
	call	_ZSt17__throw_bad_allocv@PLT
	.p2align 4,,10
	.p2align 3
.L211:
	movl	-8(%rbx), %eax
	testl	%eax, %eax
	movq	0(%rbp), %rbx
	setg	%al
	jmp	.L180
	.p2align 4,,10
	.p2align 3
.L194:
	leaq	.LC0(%rip), %rdi
	call	_ZSt20__throw_length_errorPKc@PLT
	.p2align 4,,10
	.p2align 3
.L213:
	cmpb	$0, __libc_single_threaded(%rip)
	je	.L190
	movl	-8(%rsi), %eax
	leal	-1(%rax), %edx
	movl	%edx, -8(%rsi)
.L191:
	testl	%eax, %eax
	jg	.L189
	movq	-16(%rsi), %rax
	leaq	28(,%rax,4), %rsi
	call	_ZdlPvm@PLT
	jmp	.L189
.L190:
	movl	$-1, %eax
	lock xaddl	%eax, -8(%rsi)
	jmp	.L191
	.cfi_endproc
.LFE14070:
	.size	_ZNSbIwSt11char_traitsIwESaIwEE12_M_leak_hardEv, .-_ZNSbIwSt11char_traitsIwESaIwEE12_M_leak_hardEv
	.section	.text._ZNKSt6localeclIcSt11char_traitsIcESaIcEEEbRKSbIT_T0_T1_ES9_,"axG",@progbits,_ZNKSt6localeclIcSt11char_traitsIcESaIcEEEbRKSbIT_T0_T1_ES9_,comdat
	.align 2
	.p2align 4
	.weak	_ZNKSt6localeclIcSt11char_traitsIcESaIcEEEbRKSbIT_T0_T1_ES9_
	.type	_ZNKSt6localeclIcSt11char_traitsIcESaIcEEEbRKSbIT_T0_T1_ES9_, @function
_ZNKSt6localeclIcSt11char_traitsIcESaIcEEEbRKSbIT_T0_T1_ES9_:
.LFB14709:
	.cfi_startproc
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
	movq	%rdi, %rbx
	leaq	_ZNSt7collateIcE2idE(%rip), %rdi
	call	_ZNKSt6locale2id5_M_idEv@PLT
	movq	%rax, %rdx
	movq	(%rbx), %rax
	movq	8(%rax), %rax
	movq	(%rax,%rdx,8), %rdi
	testq	%rdi, %rdi
	je	.L215
	movq	(%r12), %rcx
	movq	0(%rbp), %rsi
	leaq	_ZNK2Up10do_compareEPKcS1_S1_S1_(%rip), %rdx
	movq	(%rdi), %rax
	movq	-24(%rcx), %r8
	movq	-24(%rsi), %r9
	movq	16(%rax), %rax
	addq	%rcx, %r8
	addq	%rsi, %r9
	cmpq	%rdx, %rax
	jne	.L221
	movq	%r9, %rdx
	call	_ZNKSt7collateIcE10do_compareEPKcS2_S2_S2_@PLT
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	negl	%eax
	popq	%r12
	.cfi_def_cfa_offset 8
	shrl	$31, %eax
	ret
	.p2align 4,,10
	.p2align 3
.L221:
	.cfi_restore_state
	movq	%r9, %rdx
	call	*%rax
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	shrl	$31, %eax
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
.L215:
	.cfi_restore_state
	call	_ZSt16__throw_bad_castv@PLT
	.cfi_endproc
.LFE14709:
	.size	_ZNKSt6localeclIcSt11char_traitsIcESaIcEEEbRKSbIT_T0_T1_ES9_, .-_ZNKSt6localeclIcSt11char_traitsIcESaIcEEEbRKSbIT_T0_T1_ES9_
	.section	.text._ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_,"axG",@progbits,_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_,comdat
	.p2align 4
	.weak	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_
	.type	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_, @function
_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_:
.LFB14335:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA14335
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
	subq	$88, %rsp
	.cfi_def_cfa_offset 144
	movq	%rdi, 8(%rsp)
	movq	%rsi, 24(%rsp)
	movq	%rdx, 16(%rsp)
	movq	%fs:40, %rax
	movq	%rax, 72(%rsp)
	xorl	%eax, %eax
	cmpq	%rsi, %rdi
	je	.L222
	leaq	8(%rdi), %rax
	cmpq	%rax, %rsi
	je	.L222
	leaq	16(%rdi), %r13
	leaq	64(%rsp), %r15
	.p2align 4,,10
	.p2align 3
.L244:
	movq	8(%rsp), %r14
	leaq	-8(%r13), %rbx
	movq	16(%rsp), %rdi
	movq	%rbx, %rsi
	movq	%r14, %rdx
.LEHB23:
	call	_ZNKSt6localeclIcSt11char_traitsIcESaIcEEEbRKSbIT_T0_T1_ES9_
.LEHE23:
	testb	%al, %al
	je	.L225
	movq	-8(%r13), %rax
	movq	%rbx, %rdx
	movq	%r13, (%rsp)
	subq	%r14, %rdx
	movq	%rax, 64(%rsp)
	leaq	24+_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %rax
	movq	%rax, -8(%r13)
	movq	%rdx, %rax
	sarq	$3, %rax
	testq	%rdx, %rdx
	jle	.L230
	negq	%rax
	movq	%r13, %rbp
	leaq	8(%rbx,%rax,8), %rbx
	.p2align 4,,10
	.p2align 3
.L229:
	leaq	-16(%rbp), %rsi
	subq	$8, %rbp
	movq	%rbp, %rdi
	call	_ZNSs4swapERSs
	cmpq	%rbx, %rbp
	jne	.L229
.L230:
	movq	8(%rsp), %rdi
	movq	%r15, %rsi
	call	_ZNSs4swapERSs
	movq	64(%rsp), %rax
	leaq	_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %rcx
	leaq	-24(%rax), %rdi
	cmpq	%rcx, %rdi
	jne	.L251
.L234:
	movq	24(%rsp), %rcx
	addq	$8, %r13
	cmpq	%rcx, (%rsp)
	jne	.L244
.L222:
	movq	72(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L250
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
.L225:
	.cfi_restore_state
	leaq	48(%rsp), %rbx
	movq	16(%rsp), %rsi
	leaq	56(%rsp), %r14
	movq	%rbx, %rdi
	movq	%rbx, 32(%rsp)
	call	_ZNSt6localeC1ERKS_@PLT
	movq	%rbx, %rsi
	movq	%r14, %rdi
	leaq	-16(%r13), %rbx
	call	_ZNSt6localeC1ERKS_@PLT
	movq	-8(%r13), %rax
	movq	%r13, (%rsp)
	movq	%rax, 40(%rsp)
	movq	%rax, 64(%rsp)
	leaq	24+_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %rax
	movq	%rax, -8(%r13)
	jmp	.L235
	.p2align 4,,10
	.p2align 3
.L236:
	movq	%r12, %rsi
	movq	%rbp, %rdi
	call	_ZNSs4swapERSs
.L235:
	movq	%rbx, %rdx
	movq	%r15, %rsi
	movq	%r14, %rdi
	movq	%rbx, %r12
	leaq	8(%rbx), %rbp
.LEHB24:
	call	_ZNKSt6localeclIcSt11char_traitsIcESaIcEEEbRKSbIT_T0_T1_ES9_
.LEHE24:
	subq	$8, %rbx
	testb	%al, %al
	jne	.L236
	movq	%rbp, %rdi
	movq	%r15, %rsi
	call	_ZNSs4swapERSs
	movq	64(%rsp), %rax
	leaq	_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %rcx
	leaq	-24(%rax), %rdi
	cmpq	%rcx, %rdi
	jne	.L252
.L238:
	movq	%r14, %rdi
	call	_ZNSt6localeD1Ev@PLT
	movq	32(%rsp), %rdi
	call	_ZNSt6localeD1Ev@PLT
	jmp	.L234
	.p2align 4,,10
	.p2align 3
.L251:
	cmpb	$0, __libc_single_threaded(%rip)
	je	.L232
	movl	-8(%rax), %edx
	leal	-1(%rdx), %ecx
	movl	%ecx, -8(%rax)
.L233:
	testl	%edx, %edx
	jg	.L234
	movq	-16(%rax), %rsi
	addq	$25, %rsi
	call	_ZdlPvm@PLT
	jmp	.L234
	.p2align 4,,10
	.p2align 3
.L252:
	cmpb	$0, __libc_single_threaded(%rip)
	je	.L239
	movl	-8(%rax), %edx
	leal	-1(%rdx), %ecx
	movl	%ecx, -8(%rax)
.L240:
	testl	%edx, %edx
	jg	.L238
	movq	-16(%rax), %rsi
	addq	$25, %rsi
	call	_ZdlPvm@PLT
	jmp	.L238
.L239:
	movl	$-1, %edx
	lock xaddl	%edx, -8(%rax)
	jmp	.L240
.L232:
	movl	$-1, %edx
	lock xaddl	%edx, -8(%rax)
	jmp	.L233
.L242:
	movq	40(%rsp), %rdi
	subq	$24, %rdi
	call	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0
	movq	%r14, %rdi
	call	_ZNSt6localeD1Ev@PLT
	movq	32(%rsp), %rdi
	call	_ZNSt6localeD1Ev@PLT
	movq	72(%rsp), %rax
	subq	%fs:40, %rax
	je	.L243
.L250:
	call	__stack_chk_fail@PLT
.L246:
	endbr64
	movq	%rax, %rbx
	jmp	.L242
.L243:
	movq	%rbx, %rdi
.LEHB25:
	call	_Unwind_Resume@PLT
.LEHE25:
	.cfi_endproc
.LFE14335:
	.section	.gcc_except_table._ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_,"aG",@progbits,_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_,comdat
.LLSDA14335:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE14335-.LLSDACSB14335
.LLSDACSB14335:
	.uleb128 .LEHB23-.LFB14335
	.uleb128 .LEHE23-.LEHB23
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB24-.LFB14335
	.uleb128 .LEHE24-.LEHB24
	.uleb128 .L246-.LFB14335
	.uleb128 0
	.uleb128 .LEHB25-.LFB14335
	.uleb128 .LEHE25-.LEHB25
	.uleb128 0
	.uleb128 0
.LLSDACSE14335:
	.section	.text._ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_,"axG",@progbits,_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_,comdat
	.size	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_, .-_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_
	.section	.text._ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEElSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_,"axG",@progbits,_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEElSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_,comdat
	.p2align 4
	.weak	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEElSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_
	.type	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEElSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_, @function
_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEElSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_:
.LFB14765:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA14765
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
	subq	$88, %rsp
	.cfi_def_cfa_offset 144
	movq	%rsi, 8(%rsp)
	movq	%rdx, 32(%rsp)
	movq	%rcx, 40(%rsp)
	movq	%r8, 16(%rsp)
	movq	%fs:40, %rax
	movq	%rax, 72(%rsp)
	xorl	%eax, %eax
	leaq	-1(%rdx), %rax
	movq	%rax, %r12
	shrq	$63, %r12
	addq	%rax, %r12
	movq	%r12, %rax
	sarq	%rax
	movq	%rax, 24(%rsp)
	cmpq	%rax, %rsi
	jge	.L254
	movq	%rsi, %r15
	jmp	.L256
	.p2align 4,,10
	.p2align 3
.L273:
	movq	%rbx, %r15
.L256:
	leaq	1(%r15), %rcx
	movq	16(%rsp), %rdi
	leaq	(%rcx,%rcx), %r12
	salq	$4, %rcx
	leaq	-1(%r12), %rbx
	leaq	0(%rbp,%rcx), %r14
	leaq	0(%rbp,%rbx,8), %r13
	movq	%r14, %rsi
	movq	%r13, %rdx
.LEHB26:
	call	_ZNKSt6localeclIcSt11char_traitsIcESaIcEEEbRKSbIT_T0_T1_ES9_
.LEHE26:
	leaq	0(%rbp,%r15,8), %rdi
	testb	%al, %al
	cmove	%r14, %r13
	cmove	%r12, %rbx
	movq	%r13, %rsi
	call	_ZNSs4swapERSs
	movq	24(%rsp), %rax
	cmpq	%rax, %rbx
	jl	.L273
	testb	$1, 32(%rsp)
	je	.L270
.L259:
	movq	16(%rsp), %rsi
	leaq	56(%rsp), %r15
	movq	%r15, %rdi
	call	_ZNSt6localeC1ERKS_@PLT
	movq	40(%rsp), %rax
	movq	(%rax), %rcx
	movq	%rcx, 16(%rsp)
	movq	%rcx, 64(%rsp)
	leaq	24+_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %rcx
	movq	%rcx, (%rax)
	leaq	-1(%rbx), %rax
	movq	%rax, %r12
	shrq	$63, %r12
	addq	%rax, %r12
	movq	8(%rsp), %rax
	sarq	%r12
	cmpq	%rax, %rbx
	jle	.L274
	leaq	64(%rsp), %rax
	movq	%rax, %r14
	jmp	.L262
	.p2align 4,,10
	.p2align 3
.L285:
	movq	%r13, %rsi
	movq	%r12, %rbx
	call	_ZNSs4swapERSs
	leaq	-1(%r12), %rdx
	movq	%rdx, %rax
	shrq	$63, %rax
	addq	%rdx, %rax
	sarq	%rax
	cmpq	%r12, 8(%rsp)
	jge	.L284
	movq	%rax, %r12
.L262:
	leaq	0(%rbp,%r12,8), %r13
	movq	%r14, %rdx
	movq	%r15, %rdi
	movq	%r13, %rsi
.LEHB27:
	call	_ZNKSt6localeclIcSt11char_traitsIcESaIcEEEbRKSbIT_T0_T1_ES9_
.LEHE27:
	leaq	0(%rbp,%rbx,8), %rdi
	testb	%al, %al
	jne	.L285
.L261:
	movq	%r14, %rsi
	call	_ZNSs4swapERSs
	movq	64(%rsp), %rax
	leaq	_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %rdx
	leaq	-24(%rax), %rdi
	cmpq	%rdx, %rdi
	jne	.L286
.L264:
	movq	%r15, %rdi
	call	_ZNSt6localeD1Ev@PLT
	movq	72(%rsp), %rax
	subq	%fs:40, %rax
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
.L254:
	.cfi_restore_state
	testb	$1, 32(%rsp)
	jne	.L287
	movq	8(%rsp), %rbx
	.p2align 4,,10
	.p2align 3
.L270:
	movq	32(%rsp), %r15
	subq	$2, %r15
	movq	%r15, %rax
	shrq	$63, %rax
	addq	%r15, %rax
	sarq	%rax
	cmpq	%rbx, %rax
	jne	.L259
	leaq	1(%rbx,%rbx), %r12
	leaq	0(%rbp,%rbx,8), %rdi
	leaq	0(%rbp,%r12,8), %rsi
	movq	%r12, %rbx
	call	_ZNSs4swapERSs
	jmp	.L259
	.p2align 4,,10
	.p2align 3
.L284:
	movq	%r13, %rdi
	jmp	.L261
	.p2align 4,,10
	.p2align 3
.L286:
	cmpb	$0, __libc_single_threaded(%rip)
	je	.L265
	movl	-8(%rax), %edx
	leal	-1(%rdx), %ecx
	movl	%ecx, -8(%rax)
.L266:
	testl	%edx, %edx
	jg	.L264
	movq	-16(%rax), %rsi
	addq	$25, %rsi
	call	_ZdlPvm@PLT
	jmp	.L264
.L287:
	movq	16(%rsp), %rsi
	leaq	56(%rsp), %r15
	movq	%r15, %rdi
	call	_ZNSt6localeC1ERKS_@PLT
	movq	40(%rsp), %rcx
	movq	(%rcx), %rax
	movq	%rax, 64(%rsp)
	leaq	24+_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %rax
	movq	%rax, (%rcx)
.L260:
	movq	8(%rsp), %rax
	leaq	0(%rbp,%rax,8), %rdi
	leaq	64(%rsp), %rax
	movq	%rax, %r14
	jmp	.L261
.L265:
	movl	$-1, %edx
	lock xaddl	%edx, -8(%rax)
	jmp	.L266
.L268:
	movq	16(%rsp), %rdi
	subq	$24, %rdi
	call	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0
	movq	%r15, %rdi
	call	_ZNSt6localeD1Ev@PLT
	movq	72(%rsp), %rax
	subq	%fs:40, %rax
	je	.L269
.L281:
	call	__stack_chk_fail@PLT
.L274:
	movq	%rbx, 8(%rsp)
	jmp	.L260
.L277:
	endbr64
	movq	%rax, %rbx
	jmp	.L268
.L269:
	movq	%rbx, %rdi
.LEHB28:
	call	_Unwind_Resume@PLT
.LEHE28:
	.cfi_endproc
.LFE14765:
	.section	.gcc_except_table._ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEElSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_,"aG",@progbits,_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEElSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_,comdat
.LLSDA14765:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE14765-.LLSDACSB14765
.LLSDACSB14765:
	.uleb128 .LEHB26-.LFB14765
	.uleb128 .LEHE26-.LEHB26
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB27-.LFB14765
	.uleb128 .LEHE27-.LEHB27
	.uleb128 .L277-.LFB14765
	.uleb128 0
	.uleb128 .LEHB28-.LFB14765
	.uleb128 .LEHE28-.LEHB28
	.uleb128 0
	.uleb128 0
.LLSDACSE14765:
	.section	.text._ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEElSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_,"axG",@progbits,_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEElSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_,comdat
	.size	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEElSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_, .-_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEElSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_
	.section	.text._ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEElNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_,"axG",@progbits,_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEElNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_,comdat
	.p2align 4
	.weak	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEElNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_
	.type	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEElNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_, @function
_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEElNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_:
.LFB14085:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA14085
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
	movq	%rsi, %rbx
	subq	%rdi, %rbx
	subq	$88, %rsp
	.cfi_def_cfa_offset 144
	movq	%rdx, 16(%rsp)
	movq	%rcx, 24(%rsp)
	movq	%fs:40, %rax
	movq	%rax, 72(%rsp)
	xorl	%eax, %eax
	movq	%rsi, (%rsp)
	cmpq	$128, %rbx
	jle	.L288
	movq	%rdi, %r12
	testq	%rdx, %rdx
	je	.L351
	leaq	8(%rdi), %rax
	leaq	64(%rsp), %rbp
	movq	%rax, 8(%rsp)
	leaq	56(%rsp), %r15
.L293:
	movq	24(%rsp), %rsi
	movq	%r15, %rdi
	sarq	$4, %rbx
	leaq	(%r12,%rbx,8), %rbx
	call	_ZNSt6localeC1ERKS_@PLT
	movq	%r15, %rsi
	movq	%rbp, %rdi
	call	_ZNSt6localeC1ERKS_@PLT
	movq	(%rsp), %rax
	movq	%rbx, %rdx
	movq	%rbp, %rdi
	movq	8(%rsp), %rsi
	leaq	-8(%rax), %r13
.LEHB29:
	call	_ZNKSt6localeclIcSt11char_traitsIcESaIcEEEbRKSbIT_T0_T1_ES9_
	movq	%r13, %rdx
	testb	%al, %al
	je	.L312
	movq	%rbx, %rsi
	movq	%rbp, %rdi
	call	_ZNKSt6localeclIcSt11char_traitsIcESaIcEEEbRKSbIT_T0_T1_ES9_
	testb	%al, %al
	jne	.L317
	movq	8(%rsp), %rsi
	movq	%r13, %rdx
	movq	%rbp, %rdi
	call	_ZNKSt6localeclIcSt11char_traitsIcESaIcEEEbRKSbIT_T0_T1_ES9_
.LEHE29:
	testb	%al, %al
	je	.L315
.L347:
	movq	%r13, %rsi
	movq	%r12, %rdi
	call	_ZNSs4swapERSs
.L314:
	movq	%rbp, %rdi
	call	_ZNSt6localeD1Ev@PLT
	movq	%r15, %rsi
	movq	%rbp, %rdi
	call	_ZNSt6localeC1ERKS_@PLT
	movq	(%rsp), %r14
	movq	8(%rsp), %rbx
	.p2align 4,,10
	.p2align 3
.L318:
	movq	%r12, %rdx
	movq	%rbx, %rsi
	movq	%rbp, %rdi
	movq	%rbx, %r13
.LEHB30:
	call	_ZNKSt6localeclIcSt11char_traitsIcESaIcEEEbRKSbIT_T0_T1_ES9_
	addq	$8, %rbx
	testb	%al, %al
	jne	.L318
	leaq	-8(%r14), %rbx
	.p2align 4,,10
	.p2align 3
.L319:
	movq	%rbx, %rdx
	movq	%r12, %rsi
	movq	%rbp, %rdi
	movq	%rbx, %r14
	call	_ZNKSt6localeclIcSt11char_traitsIcESaIcEEEbRKSbIT_T0_T1_ES9_
.LEHE30:
	subq	$8, %rbx
	testb	%al, %al
	jne	.L319
	cmpq	%r14, %r13
	jnb	.L352
	movq	%r14, %rsi
	movq	%r13, %rdi
	leaq	8(%r13), %rbx
	call	_ZNSs4swapERSs
	jmp	.L318
.L312:
	movq	8(%rsp), %r14
	movq	%rbp, %rdi
	movq	%r14, %rsi
.LEHB31:
	call	_ZNKSt6localeclIcSt11char_traitsIcESaIcEEEbRKSbIT_T0_T1_ES9_
	testb	%al, %al
	je	.L316
	movq	%r14, %rsi
	movq	%r12, %rdi
	call	_ZNSs4swapERSs
	jmp	.L314
.L316:
	movq	%r13, %rdx
	movq	%rbx, %rsi
	movq	%rbp, %rdi
	call	_ZNKSt6localeclIcSt11char_traitsIcESaIcEEEbRKSbIT_T0_T1_ES9_
.LEHE31:
	testb	%al, %al
	jne	.L347
.L317:
	movq	%rbx, %rsi
	movq	%r12, %rdi
	call	_ZNSs4swapERSs
	jmp	.L314
.L351:
	movq	%rsi, %r13
	leaq	64(%rsp), %rbp
	leaq	56(%rsp), %r15
.L291:
	leaq	40(%rsp), %r14
	movq	24(%rsp), %rsi
	sarq	$3, %rbx
	movq	%r14, %rdi
	movq	%r14, 8(%rsp)
	call	_ZNSt6localeC1ERKS_@PLT
	leaq	48(%rsp), %rax
	movq	%r14, %rsi
	leaq	-2(%rbx), %r14
	movq	%rax, %rdi
	movq	%rax, 16(%rsp)
	sarq	%r14
	call	_ZNSt6localeC1ERKS_@PLT
	movq	%rbx, 24(%rsp)
	leaq	_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %rbx
	jmp	.L300
.L354:
	subq	$1, %r14
.L300:
	movq	(%r12,%r14,8), %rax
	movq	16(%rsp), %rsi
	movq	%rbp, %rdi
	movq	%rax, (%rsp)
	leaq	24+_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %rax
	movq	%rax, (%r12,%r14,8)
	call	_ZNSt6localeC1ERKS_@PLT
	movq	(%rsp), %rax
	movq	%rbp, %r8
	movq	%r15, %rcx
	movq	24(%rsp), %rdx
	movq	%r14, %rsi
	movq	%r12, %rdi
	movq	%rax, 56(%rsp)
.LEHB32:
	call	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEElSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_
.LEHE32:
	movq	56(%rsp), %rax
	leaq	-24(%rax), %rdi
	cmpq	%rbx, %rdi
	jne	.L353
.L295:
	movq	%rbp, %rdi
	call	_ZNSt6localeD1Ev@PLT
	testq	%r14, %r14
	jne	.L354
	movq	16(%rsp), %rdi
	call	_ZNSt6localeD1Ev@PLT
	movq	%r13, %rax
	subq	$8, %r13
	subq	%r12, %rax
	cmpq	$8, %rax
	jle	.L302
	.p2align 4,,10
	.p2align 3
.L310:
	leaq	24+_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %rax
	movq	0(%r13), %r14
	movq	%r12, %rsi
	movq	%r13, %rdi
	movq	%rax, 0(%r13)
	call	_ZNSs4swapERSs
	movq	8(%rsp), %rsi
	movq	%rbp, %rdi
	call	_ZNSt6localeC1ERKS_@PLT
	movq	%r14, 56(%rsp)
	movq	%r13, %r14
	movq	%rbp, %r8
	subq	%r12, %r14
	movq	%r15, %rcx
	xorl	%esi, %esi
	movq	%r12, %rdi
	movq	%r14, %rdx
	sarq	$3, %rdx
.LEHB33:
	call	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEElSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_
.LEHE33:
	movq	56(%rsp), %rax
	leaq	-24(%rax), %rdi
	cmpq	%rbx, %rdi
	jne	.L355
.L306:
	movq	%rbp, %rdi
	subq	$8, %r13
	call	_ZNSt6localeD1Ev@PLT
	cmpq	$8, %r14
	jg	.L310
.L302:
	movq	8(%rsp), %rdi
	call	_ZNSt6localeD1Ev@PLT
.L288:
	movq	72(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L349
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
.L352:
	.cfi_restore_state
	movq	%rbp, %rdi
	subq	$1, 16(%rsp)
	movq	16(%rsp), %rbx
	call	_ZNSt6localeD1Ev@PLT
	movq	%r15, %rdi
	call	_ZNSt6localeD1Ev@PLT
	movq	24(%rsp), %rsi
	movq	%rbp, %rdi
	call	_ZNSt6localeC1ERKS_@PLT
	movq	(%rsp), %rsi
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movq	%r13, %rdi
.LEHB34:
	call	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEElNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_
.LEHE34:
	movq	%r13, %rbx
	movq	%rbp, %rdi
	call	_ZNSt6localeD1Ev@PLT
	subq	%r12, %rbx
	cmpq	$128, %rbx
	jle	.L288
	cmpq	$0, 16(%rsp)
	je	.L291
	movq	%r13, (%rsp)
	jmp	.L293
.L315:
	movq	8(%rsp), %rsi
	movq	%r12, %rdi
	call	_ZNSs4swapERSs
	jmp	.L314
.L355:
	cmpb	$0, __libc_single_threaded(%rip)
	je	.L307
	movl	-8(%rax), %edx
	leal	-1(%rdx), %ecx
	movl	%ecx, -8(%rax)
.L308:
	testl	%edx, %edx
	jg	.L306
	movq	-16(%rax), %rsi
	addq	$25, %rsi
	call	_ZdlPvm@PLT
	jmp	.L306
.L353:
	cmpb	$0, __libc_single_threaded(%rip)
	je	.L296
	movl	-8(%rax), %edx
	leal	-1(%rdx), %ecx
	movl	%ecx, -8(%rax)
.L297:
	testl	%edx, %edx
	jg	.L295
	movq	-16(%rax), %rsi
	addq	$25, %rsi
	call	_ZdlPvm@PLT
	jmp	.L295
.L296:
	movl	$-1, %edx
	lock xaddl	%edx, -8(%rax)
	jmp	.L297
.L307:
	movl	$-1, %edx
	lock xaddl	%edx, -8(%rax)
	jmp	.L308
.L311:
	movq	56(%rsp), %rax
	leaq	-24(%rax), %rdi
	call	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0
	movq	%rbp, %rdi
	call	_ZNSt6localeD1Ev@PLT
	movq	%rbx, %rdi
	call	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0
.L304:
	movq	8(%rsp), %rdi
	call	_ZNSt6localeD1Ev@PLT
	movq	72(%rsp), %rax
	subq	%fs:40, %rax
	je	.L328
.L349:
	call	__stack_chk_fail@PLT
.L335:
	endbr64
	movq	%rax, %rbx
	jmp	.L330
.L339:
	endbr64
.L350:
	movq	%rax, %rbx
	jmp	.L325
.L337:
	endbr64
	movq	%rax, %r12
	jmp	.L311
.L336:
	endbr64
	movq	%rax, %r12
	jmp	.L303
.L338:
	endbr64
	jmp	.L350
.L330:
	movq	%rbp, %rdi
	call	_ZNSt6localeD1Ev@PLT
	movq	72(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L349
.L331:
	movq	%rbx, %rdi
.LEHB35:
	call	_Unwind_Resume@PLT
.L328:
	movq	%r12, %rdi
	call	_Unwind_Resume@PLT
.LEHE35:
.L303:
	movq	56(%rsp), %rax
	leaq	-24(%rax), %rdi
	call	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0
	movq	%rbp, %rdi
	call	_ZNSt6localeD1Ev@PLT
	movq	%rbx, %rdi
	call	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0
	movq	16(%rsp), %rdi
	call	_ZNSt6localeD1Ev@PLT
	jmp	.L304
.L325:
	movq	%rbp, %rdi
	call	_ZNSt6localeD1Ev@PLT
	movq	%r15, %rdi
	call	_ZNSt6localeD1Ev@PLT
	movq	72(%rsp), %rax
	subq	%fs:40, %rax
	je	.L331
	jmp	.L349
	.cfi_endproc
.LFE14085:
	.section	.gcc_except_table._ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEElNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_,"aG",@progbits,_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEElNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_,comdat
.LLSDA14085:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE14085-.LLSDACSB14085
.LLSDACSB14085:
	.uleb128 .LEHB29-.LFB14085
	.uleb128 .LEHE29-.LEHB29
	.uleb128 .L339-.LFB14085
	.uleb128 0
	.uleb128 .LEHB30-.LFB14085
	.uleb128 .LEHE30-.LEHB30
	.uleb128 .L338-.LFB14085
	.uleb128 0
	.uleb128 .LEHB31-.LFB14085
	.uleb128 .LEHE31-.LEHB31
	.uleb128 .L339-.LFB14085
	.uleb128 0
	.uleb128 .LEHB32-.LFB14085
	.uleb128 .LEHE32-.LEHB32
	.uleb128 .L336-.LFB14085
	.uleb128 0
	.uleb128 .LEHB33-.LFB14085
	.uleb128 .LEHE33-.LEHB33
	.uleb128 .L337-.LFB14085
	.uleb128 0
	.uleb128 .LEHB34-.LFB14085
	.uleb128 .LEHE34-.LEHB34
	.uleb128 .L335-.LFB14085
	.uleb128 0
	.uleb128 .LEHB35-.LFB14085
	.uleb128 .LEHE35-.LEHB35
	.uleb128 0
	.uleb128 0
.LLSDACSE14085:
	.section	.text._ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEElNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_,"axG",@progbits,_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEElNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_,comdat
	.size	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEElNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_, .-_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEElNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_
	.section	.text._ZSt4sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEESt6localeEvT_S8_T0_,"axG",@progbits,_ZSt4sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEESt6localeEvT_S8_T0_,comdat
	.p2align 4
	.weak	_ZSt4sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEESt6localeEvT_S8_T0_
	.type	_ZSt4sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEESt6localeEvT_S8_T0_, @function
_ZSt4sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEESt6localeEvT_S8_T0_:
.LFB13111:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA13111
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movq	%rsi, %r15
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
	movq	%rdi, %rbx
	subq	$136, %rsp
	.cfi_def_cfa_offset 192
	movq	%rsi, 16(%rsp)
	leaq	64(%rsp), %r14
	movq	%rdx, %rsi
	leaq	112(%rsp), %r13
	movq	%r14, %rdi
	movq	%fs:40, %rax
	movq	%rax, 120(%rsp)
	xorl	%eax, %eax
	movq	%r14, 48(%rsp)
	call	_ZNSt6localeC1ERKS_@PLT
	movq	%r14, %rsi
	movq	%r13, %rdi
	leaq	72(%rsp), %r14
	call	_ZNSt6localeC1ERKS_@PLT
	movq	%r14, %rdi
	movq	%r13, %rsi
	movq	%r14, 32(%rsp)
	call	_ZNSt6localeC1ERKS_@PLT
	movq	%r13, %rdi
	call	_ZNSt6localeD1Ev@PLT
	cmpq	%rbx, %r15
	je	.L357
	movq	%r15, %rbp
	movq	%r14, %rsi
	movq	%r13, %rdi
	call	_ZNSt6localeC1ERKS_@PLT
	subq	%rbx, %rbp
	movq	$-2, %rdx
	movq	%rbp, %rax
	sarq	$3, %rax
	je	.L358
	bsrq	%rax, %rax
	cltq
	leaq	(%rax,%rax), %rdx
.L358:
	movq	16(%rsp), %r12
	movq	%r13, %rcx
	movq	%rbx, %rdi
	movq	%r12, %rsi
.LEHB36:
	call	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEElNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_
.LEHE36:
	movq	%r13, %rdi
	leaq	80(%rsp), %r14
	call	_ZNSt6localeD1Ev@PLT
	movq	32(%rsp), %rsi
	movq	%r14, %rdi
	movq	%r14, 56(%rsp)
	call	_ZNSt6localeC1ERKS_@PLT
	cmpq	$128, %rbp
	jle	.L359
	movq	%r14, %rsi
	movq	%r13, %rdi
	leaq	128(%rbx), %r15
	call	_ZNSt6localeC1ERKS_@PLT
	movq	%r13, %rdx
	movq	%r15, %rsi
	movq	%rbx, %rdi
.LEHB37:
	call	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_
.LEHE37:
	movq	%r13, %rdi
	call	_ZNSt6localeD1Ev@PLT
	leaq	88(%rsp), %rax
	movq	%r14, %rsi
	movq	%rax, %rdi
	movq	%rax, 24(%rsp)
	call	_ZNSt6localeC1ERKS_@PLT
	cmpq	%r12, %r15
	je	.L360
	leaq	96(%rsp), %rax
	leaq	104(%rsp), %r14
	movq	%rax, 8(%rsp)
	.p2align 4,,10
	.p2align 3
.L368:
	movq	8(%rsp), %rbx
	movq	24(%rsp), %rsi
	movq	%rbx, %rdi
	call	_ZNSt6localeC1ERKS_@PLT
	movq	%rbx, %rsi
	movq	%r14, %rdi
	leaq	-8(%r15), %rbx
	call	_ZNSt6localeC1ERKS_@PLT
	movq	(%r15), %rax
	movq	%rax, 40(%rsp)
	movq	%rax, 112(%rsp)
	leaq	24+_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %rax
	movq	%rax, (%r15)
	jmp	.L361
	.p2align 4,,10
	.p2align 3
.L362:
	movq	%r12, %rsi
	movq	%rbp, %rdi
	call	_ZNSs4swapERSs
.L361:
	movq	%rbx, %rdx
	movq	%r13, %rsi
	movq	%r14, %rdi
	movq	%rbx, %r12
	leaq	8(%rbx), %rbp
.LEHB38:
	call	_ZNKSt6localeclIcSt11char_traitsIcESaIcEEEbRKSbIT_T0_T1_ES9_
.LEHE38:
	subq	$8, %rbx
	testb	%al, %al
	jne	.L362
	movq	%rbp, %rdi
	movq	%r13, %rsi
	call	_ZNSs4swapERSs
	movq	112(%rsp), %rax
	leaq	_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %rcx
	leaq	-24(%rax), %rdi
	cmpq	%rcx, %rdi
	jne	.L388
.L364:
	movq	%r14, %rdi
	addq	$8, %r15
	call	_ZNSt6localeD1Ev@PLT
	movq	8(%rsp), %rdi
	call	_ZNSt6localeD1Ev@PLT
	cmpq	%r15, 16(%rsp)
	jne	.L368
.L360:
	movq	24(%rsp), %rdi
	call	_ZNSt6localeD1Ev@PLT
	movq	56(%rsp), %rdi
	call	_ZNSt6localeD1Ev@PLT
.L357:
	movq	32(%rsp), %rdi
	call	_ZNSt6localeD1Ev@PLT
	movq	48(%rsp), %rdi
	call	_ZNSt6localeD1Ev@PLT
	movq	120(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L385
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
.L359:
	.cfi_restore_state
	movq	56(%rsp), %rsi
	movq	%r13, %rdi
	call	_ZNSt6localeC1ERKS_@PLT
	movq	16(%rsp), %rsi
	movq	%r13, %rdx
	movq	%rbx, %rdi
.LEHB39:
	call	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_
.LEHE39:
	movq	%r13, %rdi
	call	_ZNSt6localeD1Ev@PLT
	movq	56(%rsp), %rdi
	call	_ZNSt6localeD1Ev@PLT
	jmp	.L357
	.p2align 4,,10
	.p2align 3
.L388:
	cmpb	$0, __libc_single_threaded(%rip)
	je	.L365
	movl	-8(%rax), %edx
	leal	-1(%rdx), %ecx
	movl	%ecx, -8(%rax)
.L366:
	testl	%edx, %edx
	jg	.L364
	movq	-16(%rax), %rsi
	addq	$25, %rsi
	call	_ZdlPvm@PLT
	jmp	.L364
.L365:
	movl	$-1, %edx
	lock xaddl	%edx, -8(%rax)
	jmp	.L366
.L374:
	movq	%r13, %rdi
	call	_ZNSt6localeD1Ev@PLT
.L375:
	movq	32(%rsp), %rdi
	call	_ZNSt6localeD1Ev@PLT
	movq	48(%rsp), %rdi
	call	_ZNSt6localeD1Ev@PLT
	movq	120(%rsp), %rax
	subq	%fs:40, %rax
	je	.L376
.L385:
	call	__stack_chk_fail@PLT
.L379:
	endbr64
	movq	%rax, %rbx
	jmp	.L374
.L380:
	endbr64
.L387:
	movq	%rax, %rbx
	jmp	.L373
.L376:
	movq	%rbx, %rdi
.LEHB40:
	call	_Unwind_Resume@PLT
.LEHE40:
.L373:
	movq	%r13, %rdi
	call	_ZNSt6localeD1Ev@PLT
.L370:
	movq	56(%rsp), %rdi
	call	_ZNSt6localeD1Ev@PLT
	jmp	.L375
.L381:
	endbr64
	jmp	.L387
.L382:
	endbr64
	movq	%rax, %rbx
.L369:
	movq	40(%rsp), %rdi
	subq	$24, %rdi
	call	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0
	movq	%r14, %rdi
	call	_ZNSt6localeD1Ev@PLT
	movq	8(%rsp), %rdi
	call	_ZNSt6localeD1Ev@PLT
	movq	24(%rsp), %rdi
	call	_ZNSt6localeD1Ev@PLT
	jmp	.L370
	.cfi_endproc
.LFE13111:
	.section	.gcc_except_table._ZSt4sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEESt6localeEvT_S8_T0_,"aG",@progbits,_ZSt4sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEESt6localeEvT_S8_T0_,comdat
.LLSDA13111:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE13111-.LLSDACSB13111
.LLSDACSB13111:
	.uleb128 .LEHB36-.LFB13111
	.uleb128 .LEHE36-.LEHB36
	.uleb128 .L379-.LFB13111
	.uleb128 0
	.uleb128 .LEHB37-.LFB13111
	.uleb128 .LEHE37-.LEHB37
	.uleb128 .L381-.LFB13111
	.uleb128 0
	.uleb128 .LEHB38-.LFB13111
	.uleb128 .LEHE38-.LEHB38
	.uleb128 .L382-.LFB13111
	.uleb128 0
	.uleb128 .LEHB39-.LFB13111
	.uleb128 .LEHE39-.LEHB39
	.uleb128 .L380-.LFB13111
	.uleb128 0
	.uleb128 .LEHB40-.LFB13111
	.uleb128 .LEHE40-.LEHB40
	.uleb128 0
	.uleb128 0
.LLSDACSE13111:
	.section	.text._ZSt4sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEESt6localeEvT_S8_T0_,"axG",@progbits,_ZSt4sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEESt6localeEvT_S8_T0_,comdat
	.size	_ZSt4sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEESt6localeEvT_S8_T0_, .-_ZSt4sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEESt6localeEvT_S8_T0_
	.section	.rodata.str1.1
.LC5:
	.string	"1'234'567 yyy 2,5"
	.section	.rodata.str4.4,"aMS",@progbits,4
	.align 4
.LC6:
	.string	" "
	.string	""
	.string	""
	.string	""
	.string	""
	.string	""
	.string	""
	.section	.rodata.str1.1
.LC8:
	.string	"b"
.LC9:
	.string	"c"
.LC10:
	.string	"a"
.LC12:
	.string	"%Y-%m-%d %A"
.LC13:
	.string	"2024-02-29"
.LC14:
	.string	"%Y-%m-%d"
	.section	.text.unlikely,"ax",@progbits
.LCOLDB17:
	.section	.text.startup,"ax",@progbits
.LHOTB17:
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB12138:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA12138
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movl	$24, %edi
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$1720, %rsp
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 3, -56
	movq	%fs:40, %rax
	movq	%rax, -56(%rbp)
	xorl	%eax, %eax
.LEHB41:
	call	_Znwm@PLT
.LEHE41:
	xorl	%esi, %esi
	movq	%rax, %rdi
	movq	%rax, %rbx
.LEHB42:
	call	_ZNSt8numpunctIcEC2Em@PLT
.LEHE42:
	leaq	16+_ZTV1PIcE(%rip), %rax
	leaq	-1624(%rbp), %r13
	movq	%rax, (%rbx)
	movq	%r13, %rdi
	leaq	-1616(%rbp), %r14
	call	_ZNSt6localeC1Ev@PLT
	movq	%rbx, %rdx
	movq	%r13, %rsi
	movq	%r14, %rdi
.LEHB43:
	call	_ZNSt6localeC1I1PIcEEERKS_PT_
.LEHE43:
	leaq	-1584(%rbp), %r12
	movq	%r14, %rdx
	leaq	8+_ZSt4cout(%rip), %rsi
	movq	%r12, %rdi
.LEHB44:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE5imbueERKSt6locale@PLT
.LEHE44:
	movq	%r12, %rdi
	leaq	_ZSt4cout(%rip), %rbx
	leaq	-1168(%rbp), %r15
	call	_ZNSt6localeD1Ev@PLT
	movq	%r14, %rdi
	call	_ZNSt6localeD1Ev@PLT
	movq	%r13, %rdi
	call	_ZNSt6localeD1Ev@PLT
	movq	_ZSt4cout(%rip), %rax
	movsd	.LC4(%rip), %xmm0
	movq	%rbx, %rdi
	movq	-24(%rax), %rcx
	addq	%rbx, %rcx
	orl	$1, 24(%rcx)
.LEHB45:
	call	_ZNSo9_M_insertIdEERSoT_@PLT
	movl	$32, %esi
	movq	%rax, %rdi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movl	$1, %esi
	movq	%rax, %rdi
	call	_ZNSo9_M_insertIbEERSoT_@PLT
	movl	$32, %esi
	movq	%rax, %rdi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movl	$9876543, %esi
	movq	%rax, %rdi
	call	_ZNSolsEi@PLT
	movl	$10, %esi
	movq	%rax, %rdi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movq	%r14, %rdx
	leaq	.LC5(%rip), %rsi
	movq	%r12, %rdi
	call	_ZNSsC1ISaIcEEEPKcRKS0_
.LEHE45:
	movl	$8, %edx
	movq	%r12, %rsi
	movq	%r15, %rdi
	movq	%r15, -1744(%rbp)
.LEHB46:
	call	_ZNSt19basic_istringstreamIcSt11char_traitsIcESaIcEEC1ERKSsSt13_Ios_Openmode@PLT
.LEHE46:
	movq	-1584(%rbp), %rax
	leaq	-24(%rax), %rdi
	call	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0
	leaq	216(%rbx), %rsi
	movq	%r14, %rdi
	call	_ZNSt6localeC1ERKS_@PLT
	leaq	-1072(%rbp), %rsi
	movq	%r14, %rdx
	movq	%r12, %rdi
.LEHB47:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE5imbueERKSt6locale@PLT
.LEHE47:
	movq	%r12, %rdi
	call	_ZNSt6localeD1Ev@PLT
	movq	%r14, %rdi
	call	_ZNSt6localeD1Ev@PLT
	leaq	-1672(%rbp), %rsi
	movq	%r15, %rdi
.LEHB48:
	call	_ZNSi10_M_extractIlEERSiRT_@PLT
	movq	%rax, %rdi
	movq	(%rax), %rax
	leaq	-1679(%rbp), %rsi
	movq	-24(%rax), %rcx
	addq	%rdi, %rcx
	orl	$1, 24(%rcx)
	call	_ZNSi10_M_extractIbEERSiRT_@PLT
	movq	%rax, %rdi
	leaq	-1664(%rbp), %rsi
	call	_ZNSi10_M_extractIdEERSiRT_@PLT
	movq	-1672(%rbp), %rsi
	movq	%rbx, %rdi
	call	_ZNSo9_M_insertIlEERSoT_@PLT
	movzbl	-1679(%rbp), %esi
	movq	%rax, %rdi
	call	_ZNSo9_M_insertIbEERSoT_@PLT
	movsd	-1664(%rbp), %xmm0
	movq	%rax, %rdi
	call	_ZNSo9_M_insertIdEERSoT_@PLT
	xorl	%esi, %esi
	testb	$5, -1040(%rbp)
	movq	%rax, %rdi
	setne	%sil
	call	_ZNSo9_M_insertIbEERSoT_@PLT
	movq	%rax, %rdi
	movl	$10, %esi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	leaq	-1520(%rbp), %rax
	movq	%rax, %rdi
	movq	%rax, -1728(%rbp)
	call	_ZNSt19basic_ostringstreamIwSt11char_traitsIwESaIwEEC1Ev@PLT
.LEHE48:
	movl	$24, %edi
.LEHB49:
	call	_Znwm@PLT
.LEHE49:
	xorl	%esi, %esi
	movq	%rax, %rdi
	movq	%rax, %r15
.LEHB50:
	call	_ZNSt8numpunctIwEC2Em@PLT
.LEHE50:
	leaq	16+_ZTV1PIwE(%rip), %rcx
	movq	%r13, %rdi
	movq	%rcx, (%r15)
	call	_ZNSt6localeC1Ev@PLT
	movq	%r15, %rdx
	movq	%r13, %rsi
	movq	%r14, %rdi
.LEHB51:
	call	_ZNSt6localeC1I1PIwEEERKS_PT_
.LEHE51:
	leaq	-1432(%rbp), %rsi
	movq	%r14, %rdx
	movq	%r12, %rdi
.LEHB52:
	call	_ZNSt9basic_iosIwSt11char_traitsIwEE5imbueERKSt6locale@PLT
.LEHE52:
	movq	%r12, %rdi
	call	_ZNSt6localeD1Ev@PLT
	movq	%r14, %rdi
	call	_ZNSt6localeD1Ev@PLT
	movq	%r13, %rdi
	call	_ZNSt6localeD1Ev@PLT
	movq	-1728(%rbp), %rdi
	movl	$1000000, %esi
.LEHB53:
	call	_ZNSt13basic_ostreamIwSt11char_traitsIwEElsEi@PLT
	movq	%rax, %rdi
	leaq	.LC6(%rip), %rsi
	call	_ZStlsIwSt11char_traitsIwEERSt13basic_ostreamIT_T0_ES6_PKS3_@PLT
	movsd	.LC7(%rip), %xmm0
	movq	%rax, %rdi
	call	_ZNSt13basic_ostreamIwSt11char_traitsIwEE9_M_insertIdEERS2_T_@PLT
	leaq	-1656(%rbp), %rax
	leaq	-1512(%rbp), %rsi
	movq	%rax, %rdi
	movq	%rax, -1736(%rbp)
	call	_ZNKSt15basic_stringbufIwSt11char_traitsIwESaIwEE3strEv@PLT
.LEHE53:
	movq	-1656(%rbp), %rax
	movl	-8(%rax), %edx
	testl	%edx, %edx
	jns	.L390
.L393:
	movq	%rax, -1696(%rbp)
	movl	-8(%rax), %edx
	testl	%edx, %edx
	jns	.L540
.L392:
	movq	-24(%rax), %rdx
	leaq	(%rax,%rdx,4), %r15
	movq	-1696(%rbp), %rax
	cmpq	%r15, %rax
	jne	.L397
	jmp	.L395
	.p2align 4,,10
	.p2align 3
.L541:
	movl	$1, %edx
	movq	%r13, %rsi
	movq	%rbx, %rdi
.LEHB54:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
.L398:
	addq	$4, -1696(%rbp)
	movq	-1696(%rbp), %rax
	cmpq	%rax, %r15
	je	.L395
.L397:
	movq	-1696(%rbp), %rax
	movl	(%rax), %esi
	movq	(%rbx), %rax
	movb	%sil, -1624(%rbp)
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rbx,%rax)
	jne	.L541
	movsbl	%sil, %esi
	movq	%rbx, %rdi
	call	_ZNSo3putEc@PLT
	jmp	.L398
	.p2align 4,,10
	.p2align 3
.L395:
	movl	$10, %esi
	movq	%rbx, %rdi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	movl	$24, %edi
	call	_Znwm@PLT
.LEHE54:
	xorl	%esi, %esi
	movq	%rax, %rdi
	movq	%rax, %r15
.LEHB55:
	call	_ZNSt7collateIcEC2Em@PLT
.LEHE55:
	leaq	16+_ZTV2Up(%rip), %rax
	movq	%r12, %rdi
	movq	%rax, (%r15)
	call	_ZNSt6localeC1Ev@PLT
	leaq	-1648(%rbp), %rax
	movq	%r15, %rdx
	movq	%r12, %rsi
	movq	%rax, %rdi
	movq	%rax, -1720(%rbp)
.LEHB56:
	call	_ZNSt6localeC1I2UpEERKS_PT_
.LEHE56:
	movq	%r12, %rdi
	call	_ZNSt6localeD1Ev@PLT
	leaq	-432(%rbp), %rax
	movq	%r13, %rdx
	leaq	.LC8(%rip), %rsi
	movq	%rax, %rdi
	movq	%rax, -1704(%rbp)
.LEHB57:
	call	_ZNSsC1ISaIcEEEPKcRKS0_
.LEHE57:
	leaq	-424(%rbp), %rdi
	movq	%r13, %rdx
	leaq	.LC9(%rip), %rsi
.LEHB58:
	call	_ZNSsC1ISaIcEEEPKcRKS0_
.LEHE58:
	leaq	-416(%rbp), %rax
	movq	%r13, %rdx
	leaq	.LC10(%rip), %rsi
	movq	%rax, %rdi
	movq	%rax, -1712(%rbp)
.LEHB59:
	call	_ZNSsC1ISaIcEEEPKcRKS0_
.LEHE59:
	movq	-1704(%rbp), %rsi
	movq	%r12, %rcx
	movl	$3, %edx
	movq	%r14, %rdi
.LEHB60:
	call	_ZNSt6vectorISsSaISsEEC1ESt16initializer_listISsERKS0_
.LEHE60:
	leaq	-408(%rbp), %rax
	movq	-1704(%rbp), %rdx
	leaq	_ZNSs4_Rep20_S_empty_rep_storageE(%rip), %r15
	movq	%rax, -1752(%rbp)
	movq	%rax, -1696(%rbp)
.L414:
	subq	$8, -1696(%rbp)
	movq	-1696(%rbp), %rax
	movq	(%rax), %rax
	leaq	-24(%rax), %rdi
	cmpq	%r15, %rdi
	jne	.L542
.L410:
	cmpq	%rdx, -1696(%rbp)
	jne	.L414
	movq	-1720(%rbp), %rsi
	movq	%r12, %rdi
	call	_ZNSt6localeC1ERKS_@PLT
	movq	-1616(%rbp), %rax
	movq	-1608(%rbp), %r15
	movq	%r12, %rdx
	movq	%r15, %rsi
	movq	%rax, %rdi
	movq	%rax, -1696(%rbp)
.LEHB61:
	call	_ZSt4sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEESt6localeEvT_S8_T0_
.LEHE61:
	movq	%r12, %rdi
	call	_ZNSt6localeD1Ev@PLT
	movq	-1696(%rbp), %rax
	cmpq	%r15, %rax
	je	.L415
	.p2align 4,,10
	.p2align 3
.L416:
	movq	-1696(%rbp), %rax
	movq	%rbx, %rdi
	movq	(%rax), %rsi
	movq	-24(%rsi), %rdx
.LEHB62:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l@PLT
.LEHE62:
	addq	$8, -1696(%rbp)
	movq	-1696(%rbp), %rax
	cmpq	%rax, %r15
	jne	.L416
.L415:
	leaq	-1632(%rbp), %r15
	movq	%r15, %rdi
	call	_ZNSt6localeC1Ev@PLT
	movq	%r15, %rsi
	movq	%r13, %rdi
.LEHB63:
	call	_ZNKSt6locale4nameEv@PLT
.LEHE63:
	movq	-1624(%rbp), %rsi
	movq	%rbx, %rdi
.LEHB64:
	call	_ZStlsIcSt11char_traitsIcESaIcEERSt13basic_ostreamIT_T0_ES7_RKSbIS4_S5_T1_E.isra.0
	movq	-1720(%rbp), %rsi
	movq	%r12, %rdi
	movq	%rax, -1696(%rbp)
	call	_ZNKSt6locale4nameEv@PLT
.LEHE64:
	movq	-1584(%rbp), %rsi
	movq	-1696(%rbp), %rdi
.LEHB65:
	call	_ZStlsIcSt11char_traitsIcESaIcEERSt13basic_ostreamIT_T0_ES7_RKSbIS4_S5_T1_E.isra.0
	movq	%rax, %rdi
	movl	$10, %esi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
.LEHE65:
	movq	-1584(%rbp), %rax
	leaq	-24(%rax), %rdi
	call	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0
	movq	-1624(%rbp), %rax
	leaq	-24(%rax), %rdi
	call	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0
	movq	%r15, %rdi
	call	_ZNSt6localeD1Ev@PLT
	movq	-1704(%rbp), %rdi
	movq	$31536000, -1640(%rbp)
.LEHB66:
	call	_ZNSt18basic_stringstreamIcSt11char_traitsIcESaIcEEC1Ev@PLT
.LEHE66:
	movq	-1712(%rbp), %rsi
	movq	%r12, %rdi
.LEHB67:
	call	_ZNSo6sentryC1ERSo@PLT
.LEHE67:
	cmpb	$0, -1584(%rbp)
	je	.L419
	movq	-416(%rbp), %rax
	movq	-1712(%rbp), %rsi
	movq	%r13, %rdi
	addq	-24(%rax), %rsi
	addq	$208, %rsi
	call	_ZNSt6localeC1ERKS_@PLT
	movq	%r13, %rdi
.LEHB68:
	call	_ZSt9use_facetISt9money_putIcSt19ostreambuf_iteratorIcSt11char_traitsIcEEEERKT_RKSt6locale@PLT
.LEHE68:
	movq	%r13, %rdi
	movq	%rax, -1696(%rbp)
	call	_ZNSt6localeD1Ev@PLT
	movq	-416(%rbp), %rax
	movq	-1712(%rbp), %rdi
	addq	-24(%rax), %rdi
.LEHB69:
	call	_ZNKSt9basic_iosIcSt11char_traitsIcEE4fillEv@PLT
	movq	-416(%rbp), %rdx
	flds	.LC11(%rip)
	movsbl	%al, %r9d
	movq	-1696(%rbp), %rdi
	movq	-1712(%rbp), %r8
	addq	-24(%rdx), %r8
	xorl	%edx, %edx
	movq	232(%r8), %rsi
	movq	(%rdi), %r10
	fstpt	-1696(%rbp)
	testq	%rsi, %rsi
	pushq	-1688(%rbp)
	sete	%dl
	pushq	-1696(%rbp)
	xorl	%ecx, %ecx
	.cfi_escape 0x2e,0x10
	call	*16(%r10)
.LEHE69:
	popq	%rdi
	popq	%r8
	testb	%dl, %dl
	jne	.L543
.L419:
	movq	%r12, %rdi
	call	_ZNSo6sentryD1Ev@PLT
	movq	-1712(%rbp), %rdi
	movl	$32, %esi
.LEHB70:
	.cfi_escape 0x2e,0
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
	leaq	-1640(%rbp), %rdi
	movq	%rax, -1696(%rbp)
	call	gmtime@PLT
	movq	-1696(%rbp), %rsi
	movq	%r12, %rdi
	movq	%rax, -1712(%rbp)
	call	_ZNSo6sentryC1ERSo@PLT
.LEHE70:
	cmpb	$0, -1584(%rbp)
	je	.L430
	movq	-1696(%rbp), %rcx
	movq	%r13, %rdi
	movq	(%rcx), %rax
	movq	-24(%rax), %rsi
	addq	%rcx, %rsi
	addq	$208, %rsi
	call	_ZNSt6localeC1ERKS_@PLT
	movq	%r13, %rdi
.LEHB71:
	call	_ZSt9use_facetISt8time_putIcSt19ostreambuf_iteratorIcSt11char_traitsIcEEEERKT_RKSt6locale@PLT
.LEHE71:
	movq	%r13, %rdi
	movq	%rax, -1760(%rbp)
	call	_ZNSt6localeD1Ev@PLT
	movq	-1696(%rbp), %rcx
	movq	(%rcx), %rax
	movq	-24(%rax), %rdx
	addq	%rcx, %rdx
	movq	%rdx, %rdi
.LEHB72:
	call	_ZNKSt9basic_iosIcSt11char_traitsIcEE4fillEv@PLT
	movq	-1696(%rbp), %rcx
	leaq	11+.LC12(%rip), %r11
	movsbl	%al, %r8d
	movq	-1712(%rbp), %r9
	leaq	-11(%r11), %r10
	movq	-1760(%rbp), %rdi
	movq	(%rcx), %rdx
	addq	-24(%rdx), %rcx
	xorl	%edx, %edx
	movq	232(%rcx), %rsi
	pushq	%r11
	pushq	%r10
	testq	%rsi, %rsi
	sete	%dl
	.cfi_escape 0x2e,0x10
	call	_ZNKSt8time_putIcSt19ostreambuf_iteratorIcSt11char_traitsIcEEE3putES3_RSt8ios_basecPK2tmPKcSB_@PLT
.LEHE72:
	popq	%rcx
	popq	%rsi
	testb	%dl, %dl
	jne	.L544
.L430:
	movq	%r12, %rdi
	call	_ZNSo6sentryD1Ev@PLT
	movq	-1752(%rbp), %rsi
	movq	%r12, %rdi
.LEHB73:
	.cfi_escape 0x2e,0
	call	_ZNKSt15basic_stringbufIcSt11char_traitsIcESaIcEE3strEv@PLT
.LEHE73:
	movq	-1584(%rbp), %rsi
	movq	%rbx, %rdi
.LEHB74:
	call	_ZStlsIcSt11char_traitsIcESaIcEERSt13basic_ostreamIT_T0_ES7_RKSbIS4_S5_T1_E.isra.0
	movq	%rax, %rdi
	movl	$10, %esi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
.LEHE74:
	movq	-1584(%rbp), %rax
	leaq	-24(%rax), %rdi
	call	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0
	pxor	%xmm0, %xmm0
	leaq	-1678(%rbp), %rdx
	movq	%r15, %rdi
	leaq	.LC13(%rip), %rsi
	movaps	%xmm0, -1584(%rbp)
	movq	$0, -1536(%rbp)
	movaps	%xmm0, -1568(%rbp)
	movaps	%xmm0, -1552(%rbp)
.LEHB75:
	call	_ZNSsC1ISaIcEEEPKcRKS0_
.LEHE75:
	leaq	-800(%rbp), %rax
	movq	%r15, %rsi
	movl	$8, %edx
	movq	%rax, %rdi
	movq	%rax, -1696(%rbp)
	movq	%rax, %r15
.LEHB76:
	call	_ZNSt19basic_istringstreamIcSt11char_traitsIcESaIcEEC1ERKSsSt13_Ios_Openmode@PLT
.LEHE76:
	leaq	-1677(%rbp), %rdi
	xorl	%edx, %edx
	movq	%r15, %rsi
.LEHB77:
	call	_ZNSi6sentryC1ERSib@PLT
.LEHE77:
	cmpb	$0, -1677(%rbp)
	jne	.L545
.L438:
	movq	-1696(%rbp), %rdi
	call	_ZNSt19basic_istringstreamIcSt11char_traitsIcESaIcEED1Ev@PLT
	movq	-1632(%rbp), %rax
	leaq	-24(%rax), %rdi
	call	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0
	movl	-1564(%rbp), %esi
	movq	%rbx, %rdi
.LEHB78:
	call	_ZNSolsEi@PLT
	movl	-1568(%rbp), %esi
	movq	%rax, %rdi
	call	_ZNSolsEi@PLT
	movl	-1572(%rbp), %esi
	movq	%rax, %rdi
	call	_ZNSolsEi@PLT
	movq	%rax, %rdi
	movl	$10, %esi
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c@PLT
.LEHE78:
	movq	-1704(%rbp), %rdi
	call	_ZNSt18basic_stringstreamIcSt11char_traitsIcESaIcEED1Ev@PLT
	movq	%r14, %rdi
	call	_ZNSt6vectorISsSaISsEED1Ev
	movq	-1720(%rbp), %rdi
	call	_ZNSt6localeD1Ev@PLT
	movq	-1736(%rbp), %rdi
	call	_ZNSbIwSt11char_traitsIwESaIwEED1Ev
	movq	-1728(%rbp), %rdi
	call	_ZNSt19basic_ostringstreamIwSt11char_traitsIwESaIwEED1Ev@PLT
	movq	-1744(%rbp), %rdi
	call	_ZNSt19basic_istringstreamIcSt11char_traitsIcESaIcEED1Ev@PLT
	movq	-56(%rbp), %rax
	subq	%fs:40, %rax
	jne	.L546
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
.L540:
	.cfi_restore_state
	movq	-1736(%rbp), %rdi
.LEHB79:
	call	_ZNSbIwSt11char_traitsIwESaIwEE12_M_leak_hardEv
	movq	-1656(%rbp), %rax
	jmp	.L392
.L390:
	movq	-1736(%rbp), %rdi
	call	_ZNSbIwSt11char_traitsIwESaIwEE12_M_leak_hardEv
.LEHE79:
	movq	-1656(%rbp), %rax
	jmp	.L393
.L545:
	xorl	%eax, %eax
	movq	-1696(%rbp), %rsi
	movq	%r13, %rdi
	movl	%eax, -1676(%rbp)
	movq	-800(%rbp), %rax
	addq	-24(%rax), %rsi
	addq	$208, %rsi
	call	_ZNSt6localeC1ERKS_@PLT
	movq	%r13, %rdi
.LEHB80:
	call	_ZSt9use_facetISt8time_getIcSt19istreambuf_iteratorIcSt11char_traitsIcEEEERKT_RKSt6locale@PLT
.LEHE80:
	movq	%r13, %rdi
	movq	%rax, %r15
	call	_ZNSt6localeD1Ev@PLT
	movl	$4294967295, %edx
	xorl	%ecx, %ecx
	movq	%r15, %rdi
	movq	-800(%rbp), %rax
	movq	-1696(%rbp), %r9
	movq	%rdx, %r8
	addq	-24(%rax), %r9
	leaq	8+.LC14(%rip), %rax
	movq	232(%r9), %rsi
	pushq	%rax
	subq	$8, %rax
	pushq	%rax
	leaq	-1676(%rbp), %rax
	pushq	%r12
	pushq	%rax
.LEHB81:
	.cfi_escape 0x2e,0x20
	call	_ZNKSt8time_getIcSt19istreambuf_iteratorIcSt11char_traitsIcEEE3getES3_S3_RSt8ios_baseRSt12_Ios_IostateP2tmPKcSC_@PLT
.LEHE81:
	addq	$32, %rsp
.L446:
	movl	-1676(%rbp), %esi
	testl	%esi, %esi
	je	.L438
	movq	-800(%rbp), %rax
	movq	-1696(%rbp), %rdi
	addq	-24(%rax), %rdi
	orl	32(%rdi), %esi
.LEHB82:
	.cfi_escape 0x2e,0
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate@PLT
.LEHE82:
	jmp	.L438
.L542:
	cmpb	$0, __libc_single_threaded(%rip)
	je	.L411
	movl	-8(%rax), %ecx
	leal	-1(%rcx), %esi
	movl	%esi, -8(%rax)
.L412:
	testl	%ecx, %ecx
	jg	.L410
	movq	-16(%rax), %rsi
	movq	%rdx, -1760(%rbp)
	addq	$25, %rsi
	call	_ZdlPvm@PLT
	movq	-1760(%rbp), %rdx
	jmp	.L410
.L544:
	movq	-1696(%rbp), %rcx
	movq	(%rcx), %rax
	addq	-24(%rax), %rcx
	movl	32(%rcx), %esi
	movq	%rcx, %rdi
	orl	$1, %esi
.LEHB83:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate@PLT
.LEHE83:
	jmp	.L430
.L543:
	movq	-416(%rbp), %rax
	movq	-1712(%rbp), %rdi
	addq	-24(%rax), %rdi
	movl	32(%rdi), %esi
	orl	$1, %esi
.LEHB84:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate@PLT
.LEHE84:
	jmp	.L419
.L411:
	orl	$-1, %ecx
	lock xaddl	%ecx, -8(%rax)
	jmp	.L412
.L546:
	call	__stack_chk_fail@PLT
.L525:
	endbr64
	jmp	.L528
.L527:
	endbr64
	jmp	.L528
.L488:
	endbr64
	movq	%rax, %rbx
	jmp	.L465
.L492:
	endbr64
	movq	%rax, %rbx
	jmp	.L470
.L478:
	endbr64
	movq	%rax, %rbx
	jmp	.L451
.L483:
	endbr64
	movq	%rax, %rbx
	jmp	.L462
.L516:
	endbr64
	movq	%rax, %rbx
	jmp	.L538
.L494:
	endbr64
	movq	%rax, %rbx
	jmp	.L472
.L497:
	endbr64
	movq	%rax, %rbx
	jmp	.L474
.L512:
	endbr64
	movq	%rax, %r12
	movq	%rdx, %r15
	jmp	.L442
.L515:
	endbr64
	movq	%rax, %rbx
	jmp	.L405
.L496:
	endbr64
	movq	%rax, %rbx
	jmp	.L427
.L523:
	endbr64
	jmp	.L524
.L482:
	endbr64
	movq	%rax, %rbx
	jmp	.L458
.L500:
	endbr64
	movq	%rax, %r14
	jmp	.L453
.L487:
	endbr64
	movq	%rax, %rbx
	jmp	.L464
.L508:
	endbr64
	movq	%rax, -1712(%rbp)
	movq	%rdx, -1760(%rbp)
	jmp	.L431
.L493:
	endbr64
	movq	%rax, %rbx
	jmp	.L473
.L490:
	endbr64
	movq	%rax, %rbx
	jmp	.L407
.L503:
	endbr64
	movq	%rax, -1696(%rbp)
	movq	%rdx, -1760(%rbp)
	jmp	.L420
.L485:
	endbr64
	movq	%rax, %rbx
	jmp	.L459
.L486:
	endbr64
	movq	%rax, %rbx
	jmp	.L461
.L491:
	endbr64
	movq	%rax, %rbx
	jmp	.L469
.L502:
	endbr64
	movq	%rax, %rdi
	movq	%rdx, %rax
	jmp	.L421
.L507:
	endbr64
	movq	%rax, %rdi
	movq	%rdx, %rax
	jmp	.L432
.L480:
	endbr64
	movq	%rax, %rbx
	jmp	.L455
.L517:
	endbr64
	movq	%rax, %rbx
	jmp	.L403
.L495:
	endbr64
	movq	%rax, %rbx
	jmp	.L471
.L498:
	endbr64
	movq	%rax, %rbx
	jmp	.L475
.L481:
	endbr64
	movq	%rax, %rbx
	jmp	.L457
.L479:
	endbr64
	movq	%rax, %rbx
	jmp	.L450
.L489:
	endbr64
	movq	%rax, %rbx
	jmp	.L463
.L484:
	endbr64
	movq	%rax, %rbx
	jmp	.L460
.L511:
	endbr64
	movq	%rax, %rdi
	movq	%rdx, %r15
	jmp	.L443
	.section	.gcc_except_table,"a",@progbits
	.align 4
.LLSDA12138:
	.byte	0xff
	.byte	0x9b
	.uleb128 .LLSDATT12138-.LLSDATTD12138
.LLSDATTD12138:
	.byte	0x1
	.uleb128 .LLSDACSE12138-.LLSDACSB12138
.LLSDACSB12138:
	.uleb128 .LEHB41-.LFB12138
	.uleb128 .LEHE41-.LEHB41
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB42-.LFB12138
	.uleb128 .LEHE42-.LEHB42
	.uleb128 .L500-.LFB12138
	.uleb128 0
	.uleb128 .LEHB43-.LFB12138
	.uleb128 .LEHE43-.LEHB43
	.uleb128 .L478-.LFB12138
	.uleb128 0
	.uleb128 .LEHB44-.LFB12138
	.uleb128 .LEHE44-.LEHB44
	.uleb128 .L479-.LFB12138
	.uleb128 0
	.uleb128 .LEHB45-.LFB12138
	.uleb128 .LEHE45-.LEHB45
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB46-.LFB12138
	.uleb128 .LEHE46-.LEHB46
	.uleb128 .L480-.LFB12138
	.uleb128 0
	.uleb128 .LEHB47-.LFB12138
	.uleb128 .LEHE47-.LEHB47
	.uleb128 .L481-.LFB12138
	.uleb128 0
	.uleb128 .LEHB48-.LFB12138
	.uleb128 .LEHE48-.LEHB48
	.uleb128 .L482-.LFB12138
	.uleb128 0
	.uleb128 .LEHB49-.LFB12138
	.uleb128 .LEHE49-.LEHB49
	.uleb128 .L486-.LFB12138
	.uleb128 0
	.uleb128 .LEHB50-.LFB12138
	.uleb128 .LEHE50-.LEHB50
	.uleb128 .L483-.LFB12138
	.uleb128 0
	.uleb128 .LEHB51-.LFB12138
	.uleb128 .LEHE51-.LEHB51
	.uleb128 .L484-.LFB12138
	.uleb128 0
	.uleb128 .LEHB52-.LFB12138
	.uleb128 .LEHE52-.LEHB52
	.uleb128 .L485-.LFB12138
	.uleb128 0
	.uleb128 .LEHB53-.LFB12138
	.uleb128 .LEHE53-.LEHB53
	.uleb128 .L486-.LFB12138
	.uleb128 0
	.uleb128 .LEHB54-.LFB12138
	.uleb128 .LEHE54-.LEHB54
	.uleb128 .L487-.LFB12138
	.uleb128 0
	.uleb128 .LEHB55-.LFB12138
	.uleb128 .LEHE55-.LEHB55
	.uleb128 .L488-.LFB12138
	.uleb128 0
	.uleb128 .LEHB56-.LFB12138
	.uleb128 .LEHE56-.LEHB56
	.uleb128 .L489-.LFB12138
	.uleb128 0
	.uleb128 .LEHB57-.LFB12138
	.uleb128 .LEHE57-.LEHB57
	.uleb128 .L516-.LFB12138
	.uleb128 0
	.uleb128 .LEHB58-.LFB12138
	.uleb128 .LEHE58-.LEHB58
	.uleb128 .L517-.LFB12138
	.uleb128 0
	.uleb128 .LEHB59-.LFB12138
	.uleb128 .LEHE59-.LEHB59
	.uleb128 .L515-.LFB12138
	.uleb128 0
	.uleb128 .LEHB60-.LFB12138
	.uleb128 .LEHE60-.LEHB60
	.uleb128 .L490-.LFB12138
	.uleb128 0
	.uleb128 .LEHB61-.LFB12138
	.uleb128 .LEHE61-.LEHB61
	.uleb128 .L491-.LFB12138
	.uleb128 0
	.uleb128 .LEHB62-.LFB12138
	.uleb128 .LEHE62-.LEHB62
	.uleb128 .L492-.LFB12138
	.uleb128 0
	.uleb128 .LEHB63-.LFB12138
	.uleb128 .LEHE63-.LEHB63
	.uleb128 .L493-.LFB12138
	.uleb128 0
	.uleb128 .LEHB64-.LFB12138
	.uleb128 .LEHE64-.LEHB64
	.uleb128 .L494-.LFB12138
	.uleb128 0
	.uleb128 .LEHB65-.LFB12138
	.uleb128 .LEHE65-.LEHB65
	.uleb128 .L495-.LFB12138
	.uleb128 0
	.uleb128 .LEHB66-.LFB12138
	.uleb128 .LEHE66-.LEHB66
	.uleb128 .L492-.LFB12138
	.uleb128 0
	.uleb128 .LEHB67-.LFB12138
	.uleb128 .LEHE67-.LEHB67
	.uleb128 .L496-.LFB12138
	.uleb128 0
	.uleb128 .LEHB68-.LFB12138
	.uleb128 .LEHE68-.LEHB68
	.uleb128 .L503-.LFB12138
	.uleb128 0x3
	.uleb128 .LEHB69-.LFB12138
	.uleb128 .LEHE69-.LEHB69
	.uleb128 .L502-.LFB12138
	.uleb128 0x3
	.uleb128 .LEHB70-.LFB12138
	.uleb128 .LEHE70-.LEHB70
	.uleb128 .L496-.LFB12138
	.uleb128 0
	.uleb128 .LEHB71-.LFB12138
	.uleb128 .LEHE71-.LEHB71
	.uleb128 .L508-.LFB12138
	.uleb128 0x3
	.uleb128 .LEHB72-.LFB12138
	.uleb128 .LEHE72-.LEHB72
	.uleb128 .L507-.LFB12138
	.uleb128 0x3
	.uleb128 .LEHB73-.LFB12138
	.uleb128 .LEHE73-.LEHB73
	.uleb128 .L496-.LFB12138
	.uleb128 0
	.uleb128 .LEHB74-.LFB12138
	.uleb128 .LEHE74-.LEHB74
	.uleb128 .L497-.LFB12138
	.uleb128 0
	.uleb128 .LEHB75-.LFB12138
	.uleb128 .LEHE75-.LEHB75
	.uleb128 .L496-.LFB12138
	.uleb128 0
	.uleb128 .LEHB76-.LFB12138
	.uleb128 .LEHE76-.LEHB76
	.uleb128 .L498-.LFB12138
	.uleb128 0
	.uleb128 .LEHB77-.LFB12138
	.uleb128 .LEHE77-.LEHB77
	.uleb128 .L523-.LFB12138
	.uleb128 0
	.uleb128 .LEHB78-.LFB12138
	.uleb128 .LEHE78-.LEHB78
	.uleb128 .L496-.LFB12138
	.uleb128 0
	.uleb128 .LEHB79-.LFB12138
	.uleb128 .LEHE79-.LEHB79
	.uleb128 .L487-.LFB12138
	.uleb128 0
	.uleb128 .LEHB80-.LFB12138
	.uleb128 .LEHE80-.LEHB80
	.uleb128 .L512-.LFB12138
	.uleb128 0x3
	.uleb128 .LEHB81-.LFB12138
	.uleb128 .LEHE81-.LEHB81
	.uleb128 .L511-.LFB12138
	.uleb128 0x3
	.uleb128 .LEHB82-.LFB12138
	.uleb128 .LEHE82-.LEHB82
	.uleb128 .L523-.LFB12138
	.uleb128 0
	.uleb128 .LEHB83-.LFB12138
	.uleb128 .LEHE83-.LEHB83
	.uleb128 .L527-.LFB12138
	.uleb128 0
	.uleb128 .LEHB84-.LFB12138
	.uleb128 .LEHE84-.LEHB84
	.uleb128 .L525-.LFB12138
	.uleb128 0
.LLSDACSE12138:
	.byte	0x2
	.byte	0
	.byte	0x1
	.byte	0x7d
	.align 4
	.long	0

	.long	DW.ref._ZTIN10__cxxabiv115__forced_unwindE-.
.LLSDATT12138:
	.section	.text.startup
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDAC12138
	.type	main.cold, @function
main.cold:
.LFSB12138:
	nop
.L506:
	.cfi_def_cfa 6, 16
	.cfi_offset 3, -56
	.cfi_offset 6, -16
	.cfi_offset 12, -48
	.cfi_offset 13, -40
	.cfi_offset 14, -32
	.cfi_offset 15, -24
	endbr64
.L528:
	movq	%rax, %rbx
.L436:
	movq	%r12, %rdi
	call	_ZNSo6sentryD1Ev@PLT
.L427:
	movq	-1704(%rbp), %rdi
	call	_ZNSt18basic_stringstreamIcSt11char_traitsIcESaIcEED1Ev@PLT
.L470:
	movq	%r14, %rdi
	call	_ZNSt6vectorISsSaISsEED1Ev
.L468:
	movq	-1720(%rbp), %rdi
	call	_ZNSt6localeD1Ev@PLT
.L464:
	movq	-1736(%rbp), %rdi
	call	_ZNSbIwSt11char_traitsIwESaIwEED1Ev
.L461:
	movq	-1728(%rbp), %rdi
	call	_ZNSt19basic_ostringstreamIwSt11char_traitsIwESaIwEED1Ev@PLT
.L458:
	movq	-1744(%rbp), %rdi
	call	_ZNSt19basic_istringstreamIcSt11char_traitsIcESaIcEED1Ev@PLT
	movq	-56(%rbp), %rax
	subq	%fs:40, %rax
	jne	.L547
	movq	%rbx, %rdi
.LEHB85:
	call	_Unwind_Resume@PLT
.LEHE85:
.L463:
	movq	%r12, %rdi
	call	_ZNSt6localeD1Ev@PLT
	jmp	.L464
.L457:
	movq	%r14, %rdi
	call	_ZNSt6localeD1Ev@PLT
	jmp	.L458
.L547:
	call	__stack_chk_fail@PLT
.L462:
	movl	$24, %esi
	movq	%r15, %rdi
	call	_ZdlPvm@PLT
	jmp	.L461
.L471:
	movq	-1584(%rbp), %rax
	leaq	-24(%rax), %rdi
	call	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0
.L472:
	movq	-1624(%rbp), %rax
	leaq	-24(%rax), %rdi
	call	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0
.L473:
	movq	%r15, %rdi
	call	_ZNSt6localeD1Ev@PLT
	jmp	.L470
.L442:
	movq	%r13, %rdi
	call	_ZNSt6localeD1Ev@PLT
	movq	%r12, %rdi
.L443:
	subq	$1, %r15
	je	.L548
	call	__cxa_begin_catch@PLT
	movq	-800(%rbp), %rax
	movl	$1, %esi
	movq	-1696(%rbp), %rdi
	addq	-24(%rax), %rdi
.LEHB86:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE11_M_setstateESt12_Ios_Iostate@PLT
.LEHE86:
.LEHB87:
	call	__cxa_end_catch@PLT
.LEHE87:
	jmp	.L446
.L455:
	movq	-1584(%rbp), %rax
	leaq	-24(%rax), %rdi
	call	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0
	movq	-56(%rbp), %rax
	subq	%fs:40, %rax
	jne	.L549
	movq	%rbx, %rdi
.LEHB88:
	call	_Unwind_Resume@PLT
.LEHE88:
.L420:
	movq	%r13, %rdi
	call	_ZNSt6localeD1Ev@PLT
	movq	-1696(%rbp), %rdi
	movq	-1760(%rbp), %rax
.L421:
	subq	$1, %rax
	je	.L550
	call	__cxa_begin_catch@PLT
	movq	-416(%rbp), %rax
	movl	$1, %esi
	movq	-1712(%rbp), %rdi
	addq	-24(%rax), %rdi
.LEHB89:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE11_M_setstateESt12_Ios_Iostate@PLT
.LEHE89:
.LEHB90:
	call	__cxa_end_catch@PLT
.LEHE90:
	jmp	.L419
.L550:
	call	__cxa_begin_catch@PLT
	movq	-416(%rbp), %rax
	movl	$1, %esi
	movq	-1712(%rbp), %rdi
	addq	-24(%rax), %rdi
.LEHB91:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE11_M_setstateESt12_Ios_Iostate@PLT
	movq	-56(%rbp), %rax
	subq	%fs:40, %rax
	jne	.L551
	call	__cxa_rethrow@PLT
.LEHE91:
.L501:
	endbr64
	jmp	.L528
.L505:
	endbr64
	movq	%rax, %rbx
	call	__cxa_end_catch@PLT
	jmp	.L436
.L551:
	call	__stack_chk_fail@PLT
.L504:
	endbr64
.L539:
	movq	%rax, %rbx
	call	__cxa_end_catch@PLT
	jmp	.L436
.L549:
	call	__stack_chk_fail@PLT
.L548:
	call	__cxa_begin_catch@PLT
	movq	-800(%rbp), %rax
	movl	$1, %esi
	movq	-1696(%rbp), %rdi
	addq	-24(%rax), %rdi
.LEHB92:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE11_M_setstateESt12_Ios_Iostate@PLT
	movq	-56(%rbp), %rax
	subq	%fs:40, %rax
	jne	.L552
	call	__cxa_rethrow@PLT
.LEHE92:
.L499:
	endbr64
.L524:
	movq	%rax, %rbx
	jmp	.L448
.L514:
	endbr64
	movq	%rax, %rbx
	call	__cxa_end_catch@PLT
.L448:
	movq	-1696(%rbp), %rdi
	call	_ZNSt19basic_istringstreamIcSt11char_traitsIcESaIcEED1Ev@PLT
.L475:
	movq	-1632(%rbp), %rax
	leaq	-24(%rax), %rdi
	call	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0
	jmp	.L427
.L552:
	call	__stack_chk_fail@PLT
.L513:
	endbr64
	movq	%rax, %rbx
	call	__cxa_end_catch@PLT
	jmp	.L448
.L465:
	movl	$24, %esi
	movq	%r15, %rdi
	call	_ZdlPvm@PLT
	jmp	.L464
.L407:
	leaq	-408(%rbp), %rax
	movq	%rax, %r14
.L408:
	movq	-8(%r14), %rax
	subq	$8, %r14
	leaq	-24(%rax), %rdi
	movq	%rax, -1696(%rbp)
	call	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0
	movq	-1704(%rbp), %rax
	cmpq	%rax, %r14
	jne	.L408
.L538:
	movl	$2, %eax
.L401:
	movl	$2, %edx
	subq	%rax, %rdx
	movq	-1704(%rbp), %rax
	leaq	(%rax,%rdx,8), %rax
	movq	%rax, %r14
.L467:
	movq	-1704(%rbp), %rcx
	movq	%r14, %rax
	cmpq	%rcx, %r14
	je	.L468
	subq	$8, %rax
	movq	%rax, %r14
	movq	(%rax), %rax
	leaq	-24(%rax), %rdi
	movq	%rax, -1696(%rbp)
	call	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0
	jmp	.L467
.L405:
	xorl	%eax, %eax
	jmp	.L401
.L403:
	movl	$1, %eax
	jmp	.L401
.L453:
	movl	$24, %esi
	movq	%rbx, %rdi
	call	_ZdlPvm@PLT
	movq	-56(%rbp), %rax
	subq	%fs:40, %rax
	jne	.L553
	movq	%r14, %rdi
.LEHB93:
	call	_Unwind_Resume@PLT
.L450:
	movq	%r14, %rdi
	call	_ZNSt6localeD1Ev@PLT
.L451:
	movq	%r13, %rdi
	call	_ZNSt6localeD1Ev@PLT
	movq	-56(%rbp), %rax
	subq	%fs:40, %rax
	jne	.L554
	movq	%rbx, %rdi
	call	_Unwind_Resume@PLT
.LEHE93:
.L459:
	movq	%r14, %rdi
	call	_ZNSt6localeD1Ev@PLT
.L460:
	movq	%r13, %rdi
	call	_ZNSt6localeD1Ev@PLT
	jmp	.L461
.L554:
	call	__stack_chk_fail@PLT
.L553:
	call	__stack_chk_fail@PLT
.L469:
	movq	%r12, %rdi
	call	_ZNSt6localeD1Ev@PLT
	jmp	.L470
.L474:
	movq	-1584(%rbp), %rax
	leaq	-24(%rax), %rdi
	call	_ZNSs4_Rep10_M_disposeERKSaIcE.isra.0
	jmp	.L427
.L431:
	movq	%r13, %rdi
	call	_ZNSt6localeD1Ev@PLT
	movq	-1712(%rbp), %rdi
	movq	-1760(%rbp), %rax
.L432:
	subq	$1, %rax
	je	.L555
	call	__cxa_begin_catch@PLT
	movq	-1696(%rbp), %rcx
	movl	$1, %esi
	movq	(%rcx), %rax
	addq	-24(%rax), %rcx
	movq	%rcx, %rdi
.LEHB94:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE11_M_setstateESt12_Ios_Iostate@PLT
.LEHE94:
.LEHB95:
	call	__cxa_end_catch@PLT
.LEHE95:
	jmp	.L430
.L555:
	call	__cxa_begin_catch@PLT
	movq	-1696(%rbp), %rcx
	movl	$1, %esi
	movq	(%rcx), %rax
	addq	-24(%rax), %rcx
	movq	%rcx, %rdi
.LEHB96:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE11_M_setstateESt12_Ios_Iostate@PLT
	movq	-56(%rbp), %rax
	subq	%fs:40, %rax
	jne	.L556
	call	__cxa_rethrow@PLT
.LEHE96:
.L510:
	endbr64
	movq	%rax, %rbx
	call	__cxa_end_catch@PLT
	jmp	.L436
.L556:
	call	__stack_chk_fail@PLT
.L509:
	endbr64
	jmp	.L539
	.cfi_endproc
.LFE12138:
	.section	.gcc_except_table
	.align 4
.LLSDAC12138:
	.byte	0xff
	.byte	0x9b
	.uleb128 .LLSDATTC12138-.LLSDATTDC12138
.LLSDATTDC12138:
	.byte	0x1
	.uleb128 .LLSDACSEC12138-.LLSDACSBC12138
.LLSDACSBC12138:
	.uleb128 .LEHB85-.LCOLDB17
	.uleb128 .LEHE85-.LEHB85
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB86-.LCOLDB17
	.uleb128 .LEHE86-.LEHB86
	.uleb128 .L514-.LCOLDB17
	.uleb128 0
	.uleb128 .LEHB87-.LCOLDB17
	.uleb128 .LEHE87-.LEHB87
	.uleb128 .L499-.LCOLDB17
	.uleb128 0
	.uleb128 .LEHB88-.LCOLDB17
	.uleb128 .LEHE88-.LEHB88
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB89-.LCOLDB17
	.uleb128 .LEHE89-.LEHB89
	.uleb128 .L505-.LCOLDB17
	.uleb128 0
	.uleb128 .LEHB90-.LCOLDB17
	.uleb128 .LEHE90-.LEHB90
	.uleb128 .L501-.LCOLDB17
	.uleb128 0
	.uleb128 .LEHB91-.LCOLDB17
	.uleb128 .LEHE91-.LEHB91
	.uleb128 .L504-.LCOLDB17
	.uleb128 0
	.uleb128 .LEHB92-.LCOLDB17
	.uleb128 .LEHE92-.LEHB92
	.uleb128 .L513-.LCOLDB17
	.uleb128 0
	.uleb128 .LEHB93-.LCOLDB17
	.uleb128 .LEHE93-.LEHB93
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB94-.LCOLDB17
	.uleb128 .LEHE94-.LEHB94
	.uleb128 .L510-.LCOLDB17
	.uleb128 0
	.uleb128 .LEHB95-.LCOLDB17
	.uleb128 .LEHE95-.LEHB95
	.uleb128 .L506-.LCOLDB17
	.uleb128 0
	.uleb128 .LEHB96-.LCOLDB17
	.uleb128 .LEHE96-.LEHB96
	.uleb128 .L509-.LCOLDB17
	.uleb128 0
.LLSDACSEC12138:
	.byte	0x2
	.byte	0
	.byte	0x1
	.byte	0x7d
	.align 4
	.long	0

	.long	DW.ref._ZTIN10__cxxabiv115__forced_unwindE-.
.LLSDATTC12138:
	.section	.text.unlikely
	.section	.text.startup
	.size	main, .-main
	.section	.text.unlikely
	.size	main.cold, .-main.cold
.LCOLDE17:
	.section	.text.startup
.LHOTE17:
	.weak	_ZTS2Up
	.section	.rodata._ZTS2Up,"aG",@progbits,_ZTS2Up,comdat
	.type	_ZTS2Up, @object
	.size	_ZTS2Up, 4
_ZTS2Up:
	.string	"2Up"
	.weak	_ZTI2Up
	.section	.data.rel.ro._ZTI2Up,"awG",@progbits,_ZTI2Up,comdat
	.align 8
	.type	_ZTI2Up, @object
	.size	_ZTI2Up, 24
_ZTI2Up:
	.quad	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	_ZTS2Up
	.quad	_ZTISt7collateIcE
	.weak	_ZTS1PIcE
	.section	.rodata._ZTS1PIcE,"aG",@progbits,_ZTS1PIcE,comdat
	.type	_ZTS1PIcE, @object
	.size	_ZTS1PIcE, 6
_ZTS1PIcE:
	.string	"1PIcE"
	.weak	_ZTI1PIcE
	.section	.data.rel.ro._ZTI1PIcE,"awG",@progbits,_ZTI1PIcE,comdat
	.align 8
	.type	_ZTI1PIcE, @object
	.size	_ZTI1PIcE, 24
_ZTI1PIcE:
	.quad	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	_ZTS1PIcE
	.quad	_ZTISt8numpunctIcE
	.weak	_ZTS1PIwE
	.section	.rodata._ZTS1PIwE,"aG",@progbits,_ZTS1PIwE,comdat
	.type	_ZTS1PIwE, @object
	.size	_ZTS1PIwE, 6
_ZTS1PIwE:
	.string	"1PIwE"
	.weak	_ZTI1PIwE
	.section	.data.rel.ro._ZTI1PIwE,"awG",@progbits,_ZTI1PIwE,comdat
	.align 8
	.type	_ZTI1PIwE, @object
	.size	_ZTI1PIwE, 24
_ZTI1PIwE:
	.quad	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	_ZTS1PIwE
	.quad	_ZTISt8numpunctIwE
	.weak	_ZTV2Up
	.section	.data.rel.ro._ZTV2Up,"awG",@progbits,_ZTV2Up,comdat
	.align 8
	.type	_ZTV2Up, @object
	.size	_ZTV2Up, 56
_ZTV2Up:
	.quad	0
	.quad	_ZTI2Up
	.quad	_ZN2UpD1Ev
	.quad	_ZN2UpD0Ev
	.quad	_ZNK2Up10do_compareEPKcS1_S1_S1_
	.quad	_ZNKSt7collateIcE12do_transformEPKcS2_
	.quad	_ZNKSt7collateIcE7do_hashEPKcS2_
	.weak	_ZTV1PIcE
	.section	.data.rel.ro._ZTV1PIcE,"awG",@progbits,_ZTV1PIcE,comdat
	.align 8
	.type	_ZTV1PIcE, @object
	.size	_ZTV1PIcE, 72
_ZTV1PIcE:
	.quad	0
	.quad	_ZTI1PIcE
	.quad	_ZN1PIcED1Ev
	.quad	_ZN1PIcED0Ev
	.quad	_ZNK1PIcE16do_decimal_pointEv
	.quad	_ZNK1PIcE16do_thousands_sepEv
	.quad	_ZNK1PIcE11do_groupingEv
	.quad	_ZNK1PIcE11do_truenameEv
	.quad	_ZNKSt8numpunctIcE12do_falsenameEv
	.weak	_ZTV1PIwE
	.section	.data.rel.ro._ZTV1PIwE,"awG",@progbits,_ZTV1PIwE,comdat
	.align 8
	.type	_ZTV1PIwE, @object
	.size	_ZTV1PIwE, 72
_ZTV1PIwE:
	.quad	0
	.quad	_ZTI1PIwE
	.quad	_ZN1PIwED1Ev
	.quad	_ZN1PIwED0Ev
	.quad	_ZNK1PIwE16do_decimal_pointEv
	.quad	_ZNK1PIwE16do_thousands_sepEv
	.quad	_ZNK1PIwE11do_groupingEv
	.quad	_ZNK1PIwE11do_truenameEv
	.quad	_ZNKSt8numpunctIwE12do_falsenameEv
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC4:
	.long	-2147483648
	.long	1093850759
	.align 8
.LC7:
	.long	0
	.long	1074397184
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC11:
	.long	1178657792
	.hidden	DW.ref._ZTIN10__cxxabiv115__forced_unwindE
	.weak	DW.ref._ZTIN10__cxxabiv115__forced_unwindE
	.section	.data.rel.local.DW.ref._ZTIN10__cxxabiv115__forced_unwindE,"awG",@progbits,DW.ref._ZTIN10__cxxabiv115__forced_unwindE,comdat
	.align 8
	.type	DW.ref._ZTIN10__cxxabiv115__forced_unwindE, @object
	.size	DW.ref._ZTIN10__cxxabiv115__forced_unwindE, 8
DW.ref._ZTIN10__cxxabiv115__forced_unwindE:
	.quad	_ZTIN10__cxxabiv115__forced_unwindE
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
