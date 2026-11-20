# exit: 0
	.file	"objects.cpp"
	.text
	.section	.text._ZNK6Square4areaEv,"axG",@progbits,_ZNK6Square4areaEv,comdat
	.align 2
	.p2align 4
	.weak	_ZNK6Square4areaEv
	.type	_ZNK6Square4areaEv, @function
_ZNK6Square4areaEv:
.LFB19:
	.cfi_startproc
	endbr64
	movl	8(%rdi), %eax
	imull	%eax, %eax
	ret
	.cfi_endproc
.LFE19:
	.size	_ZNK6Square4areaEv, .-_ZNK6Square4areaEv
	.section	.text._ZN6SquareD2Ev,"axG",@progbits,_ZN6SquareD5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZN6SquareD2Ev
	.type	_ZN6SquareD2Ev, @function
_ZN6SquareD2Ev:
.LFB22:
	.cfi_startproc
	endbr64
	subl	$1, alive(%rip)
	ret
	.cfi_endproc
.LFE22:
	.size	_ZN6SquareD2Ev, .-_ZN6SquareD2Ev
	.weak	_ZN6SquareD1Ev
	.set	_ZN6SquareD1Ev,_ZN6SquareD2Ev
	.section	.text._ZNK6Twice14areaEv,"axG",@progbits,_ZNK6Twice14areaEv,comdat
	.align 2
	.p2align 4
	.weak	_ZNK6Twice14areaEv
	.type	_ZNK6Twice14areaEv, @function
_ZNK6Twice14areaEv:
.LFB31:
	.cfi_startproc
	endbr64
	movl	$1, %eax
	ret
	.cfi_endproc
.LFE31:
	.size	_ZNK6Twice14areaEv, .-_ZNK6Twice14areaEv
	.section	.text._ZNK6Twice24areaEv,"axG",@progbits,_ZNK6Twice24areaEv,comdat
	.align 2
	.p2align 4
	.weak	_ZNK6Twice24areaEv
	.type	_ZNK6Twice24areaEv, @function
_ZNK6Twice24areaEv:
.LFB32:
	.cfi_startproc
	endbr64
	movl	$2, %eax
	ret
	.cfi_endproc
.LFE32:
	.size	_ZNK6Twice24areaEv, .-_ZNK6Twice24areaEv
	.section	.text._ZN6Hidden1fEv,"axG",@progbits,_ZN6Hidden1fEv,comdat
	.align 2
	.p2align 4
	.weak	_ZN6Hidden1fEv
	.type	_ZN6Hidden1fEv, @function
_ZN6Hidden1fEv:
.LFB34:
	.cfi_startproc
	endbr64
	ret
	.cfi_endproc
.LFE34:
	.size	_ZN6Hidden1fEv, .-_ZN6Hidden1fEv
	.section	.text._ZN6Twice1D2Ev,"axG",@progbits,_ZN6Twice1D5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZN6Twice1D2Ev
	.type	_ZN6Twice1D2Ev, @function
_ZN6Twice1D2Ev:
.LFB64:
	.cfi_startproc
	endbr64
	subl	$1, alive(%rip)
	ret
	.cfi_endproc
.LFE64:
	.size	_ZN6Twice1D2Ev, .-_ZN6Twice1D2Ev
	.weak	_ZN6Twice1D1Ev
	.set	_ZN6Twice1D1Ev,_ZN6Twice1D2Ev
	.section	.text._ZN3TwoD2Ev,"axG",@progbits,_ZN3TwoD5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZN3TwoD2Ev
	.type	_ZN3TwoD2Ev, @function
_ZN3TwoD2Ev:
.LFB77:
	.cfi_startproc
	endbr64
	subl	$2, alive(%rip)
	ret
	.cfi_endproc
.LFE77:
	.size	_ZN3TwoD2Ev, .-_ZN3TwoD2Ev
	.weak	_ZN3TwoD1Ev
	.set	_ZN3TwoD1Ev,_ZN3TwoD2Ev
	.section	.text._ZN6HiddenD2Ev,"axG",@progbits,_ZN6HiddenD5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZN6HiddenD2Ev
	.type	_ZN6HiddenD2Ev, @function
_ZN6HiddenD2Ev:
.LFB84:
	.cfi_startproc
	endbr64
	ret
	.cfi_endproc
.LFE84:
	.size	_ZN6HiddenD2Ev, .-_ZN6HiddenD2Ev
	.weak	_ZN6HiddenD1Ev
	.set	_ZN6HiddenD1Ev,_ZN6HiddenD2Ev
	.section	.text._ZN4BothD1Ev,"axG",@progbits,_ZN4BothD1Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZN4BothD1Ev
	.type	_ZN4BothD1Ev, @function
_ZN4BothD1Ev:
.LFB96:
	.cfi_startproc
	endbr64
	ret
	.cfi_endproc
.LFE96:
	.size	_ZN4BothD1Ev, .-_ZN4BothD1Ev
	.text
	.p2align 4
	.globl	_Z4morev
	.type	_Z4morev, @function
_Z4morev:
.LFB37:
	.cfi_startproc
	endbr64
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	movq	spare(%rip), %rdi
	addl	$1, calls(%rip)
	testq	%rdi, %rdi
	je	.L12
	call	_ZdaPv@PLT
.L12:
	movq	$0, spare(%rip)
	xorl	%edi, %edi
	addq	$8, %rsp
	.cfi_def_cfa_offset 8
	jmp	_ZSt15set_new_handlerPFvvE@PLT
	.cfi_endproc
.LFE37:
	.size	_Z4morev, .-_Z4morev
	.section	.rodata._ZN5NamedD2Ev.str1.1,"aMS",@progbits,1
.LC0:
	.string	"bye %s\n"
	.section	.text._ZN5NamedD2Ev,"axG",@progbits,_ZN5NamedD5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZN5NamedD2Ev
	.type	_ZN5NamedD2Ev, @function
_ZN5NamedD2Ev:
.LFB13:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA13
	endbr64
	leaq	16+_ZTV5Named(%rip), %rax
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	movq	8(%rdi), %rsi
	movq	%rax, (%rdi)
	leaq	.LC0(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	addq	$8, %rsp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE13:
	.globl	__gxx_personality_v0
	.section	.gcc_except_table._ZN5NamedD2Ev,"aG",@progbits,_ZN5NamedD5Ev,comdat
.LLSDA13:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE13-.LLSDACSB13
.LLSDACSB13:
.LLSDACSE13:
	.section	.text._ZN5NamedD2Ev,"axG",@progbits,_ZN5NamedD5Ev,comdat
	.size	_ZN5NamedD2Ev, .-_ZN5NamedD2Ev
	.weak	_ZN5NamedD1Ev
	.set	_ZN5NamedD1Ev,_ZN5NamedD2Ev
	.section	.text._ZN5LabelD2Ev,"axG",@progbits,_ZN5LabelD5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZN5LabelD2Ev
	.type	_ZN5LabelD2Ev, @function
_ZN5LabelD2Ev:
.LFB99:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA99
	endbr64
	leaq	16+_ZTV5Label(%rip), %rax
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	movq	24(%rdi), %rsi
	movq	%rax, (%rdi)
	leaq	16+_ZTV5Named(%rip), %rax
	movq	%rax, 16(%rdi)
	leaq	.LC0(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	subl	$1, alive(%rip)
	addq	$8, %rsp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE99:
	.section	.gcc_except_table._ZN5LabelD2Ev,"aG",@progbits,_ZN5LabelD5Ev,comdat
.LLSDA99:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE99-.LLSDACSB99
.LLSDACSB99:
.LLSDACSE99:
	.section	.text._ZN5LabelD2Ev,"axG",@progbits,_ZN5LabelD5Ev,comdat
	.size	_ZN5LabelD2Ev, .-_ZN5LabelD2Ev
	.weak	_ZN5LabelD1Ev
	.set	_ZN5LabelD1Ev,_ZN5LabelD2Ev
	.section	.text._ZN5NamedD0Ev,"axG",@progbits,_ZN5NamedD5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZN5NamedD0Ev
	.type	_ZN5NamedD0Ev, @function
_ZN5NamedD0Ev:
.LFB15:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA15
	endbr64
	leaq	16+_ZTV5Named(%rip), %rax
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movq	8(%rdi), %rsi
	movq	%rdi, %rbx
	movq	%rax, (%rdi)
	leaq	.LC0(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movq	%rbx, %rdi
	movl	$16, %esi
	popq	%rbx
	.cfi_def_cfa_offset 8
	jmp	_ZdlPvm@PLT
	.cfi_endproc
.LFE15:
	.section	.gcc_except_table._ZN5NamedD0Ev,"aG",@progbits,_ZN5NamedD5Ev,comdat
.LLSDA15:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE15-.LLSDACSB15
.LLSDACSB15:
.LLSDACSE15:
	.section	.text._ZN5NamedD0Ev,"axG",@progbits,_ZN5NamedD5Ev,comdat
	.size	_ZN5NamedD0Ev, .-_ZN5NamedD0Ev
	.section	.text._ZN6HiddenD0Ev,"axG",@progbits,_ZN6HiddenD5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZN6HiddenD0Ev
	.type	_ZN6HiddenD0Ev, @function
_ZN6HiddenD0Ev:
.LFB86:
	.cfi_startproc
	endbr64
	movl	$16, %esi
	jmp	_ZdlPvm@PLT
	.cfi_endproc
.LFE86:
	.size	_ZN6HiddenD0Ev, .-_ZN6HiddenD0Ev
	.section	.text._ZN6Twice1D0Ev,"axG",@progbits,_ZN6Twice1D5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZN6Twice1D0Ev
	.type	_ZN6Twice1D0Ev, @function
_ZN6Twice1D0Ev:
.LFB66:
	.cfi_startproc
	endbr64
	subl	$1, alive(%rip)
	movl	$8, %esi
	jmp	_ZdlPvm@PLT
	.cfi_endproc
.LFE66:
	.size	_ZN6Twice1D0Ev, .-_ZN6Twice1D0Ev
	.section	.text._ZN3TwoD0Ev,"axG",@progbits,_ZN3TwoD5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZN3TwoD0Ev
	.type	_ZN3TwoD0Ev, @function
_ZN3TwoD0Ev:
.LFB79:
	.cfi_startproc
	endbr64
	subl	$2, alive(%rip)
	movl	$16, %esi
	jmp	_ZdlPvm@PLT
	.cfi_endproc
.LFE79:
	.size	_ZN3TwoD0Ev, .-_ZN3TwoD0Ev
	.section	.text._ZN6SquareD0Ev,"axG",@progbits,_ZN6SquareD5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZN6SquareD0Ev
	.type	_ZN6SquareD0Ev, @function
_ZN6SquareD0Ev:
.LFB24:
	.cfi_startproc
	endbr64
	subl	$1, alive(%rip)
	movl	$16, %esi
	jmp	_ZdlPvm@PLT
	.cfi_endproc
.LFE24:
	.size	_ZN6SquareD0Ev, .-_ZN6SquareD0Ev
	.section	.text._ZN4BothD0Ev,"axG",@progbits,_ZN4BothD0Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZN4BothD0Ev
	.type	_ZN4BothD0Ev, @function
_ZN4BothD0Ev:
.LFB97:
	.cfi_startproc
	endbr64
	movl	$48, %esi
	jmp	_ZdlPvm@PLT
	.cfi_endproc
.LFE97:
	.size	_ZN4BothD0Ev, .-_ZN4BothD0Ev
	.section	.text._ZN4BothD1Ev,"axG",@progbits,_ZN4BothD1Ev,comdat
	.p2align 4
	.weak	_ZThn16_N4BothD1Ev
	.type	_ZThn16_N4BothD1Ev, @function
_ZThn16_N4BothD1Ev:
.LFB102:
	.cfi_startproc
	endbr64
	ret
	.cfi_endproc
.LFE102:
	.size	_ZThn16_N4BothD1Ev, .-_ZThn16_N4BothD1Ev
	.p2align 4
	.weak	_ZTv0_n24_N4BothD1Ev
	.type	_ZTv0_n24_N4BothD1Ev, @function
_ZTv0_n24_N4BothD1Ev:
.LFB103:
	.cfi_startproc
	endbr64
	ret
	.cfi_endproc
.LFE103:
	.size	_ZTv0_n24_N4BothD1Ev, .-_ZTv0_n24_N4BothD1Ev
	.section	.text._ZN3TwoD2Ev,"axG",@progbits,_ZN3TwoD5Ev,comdat
	.p2align 4
	.weak	_ZThn8_N3TwoD1Ev
	.type	_ZThn8_N3TwoD1Ev, @function
_ZThn8_N3TwoD1Ev:
.LFB104:
	.cfi_startproc
	endbr64
	subl	$2, alive(%rip)
	ret
	.cfi_endproc
.LFE104:
	.size	_ZThn8_N3TwoD1Ev, .-_ZThn8_N3TwoD1Ev
	.section	.text._ZN4BothD0Ev,"axG",@progbits,_ZN4BothD0Ev,comdat
	.p2align 4
	.weak	_ZThn16_N4BothD0Ev
	.type	_ZThn16_N4BothD0Ev, @function
_ZThn16_N4BothD0Ev:
.LFB105:
	.cfi_startproc
	endbr64
	subq	$16, %rdi
	movl	$48, %esi
	jmp	_ZdlPvm@PLT
	.cfi_endproc
.LFE105:
	.size	_ZThn16_N4BothD0Ev, .-_ZThn16_N4BothD0Ev
	.p2align 4
	.weak	_ZTv0_n24_N4BothD0Ev
	.type	_ZTv0_n24_N4BothD0Ev, @function
_ZTv0_n24_N4BothD0Ev:
.LFB106:
	.cfi_startproc
	endbr64
	movq	(%rdi), %rax
	movl	$48, %esi
	addq	-24(%rax), %rdi
	jmp	_ZdlPvm@PLT
	.cfi_endproc
.LFE106:
	.size	_ZTv0_n24_N4BothD0Ev, .-_ZTv0_n24_N4BothD0Ev
	.section	.text._ZN3TwoD0Ev,"axG",@progbits,_ZN3TwoD5Ev,comdat
	.p2align 4
	.weak	_ZThn8_N3TwoD0Ev
	.type	_ZThn8_N3TwoD0Ev, @function
_ZThn8_N3TwoD0Ev:
.LFB108:
	.cfi_startproc
	endbr64
	subl	$2, alive(%rip)
	subq	$8, %rdi
	movl	$16, %esi
	jmp	_ZdlPvm@PLT
	.cfi_endproc
.LFE108:
	.size	_ZThn8_N3TwoD0Ev, .-_ZThn8_N3TwoD0Ev
	.section	.text._ZN5LabelD0Ev,"axG",@progbits,_ZN5LabelD5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZN5LabelD0Ev
	.type	_ZN5LabelD0Ev, @function
_ZN5LabelD0Ev:
.LFB101:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA101
	endbr64
	leaq	16+_ZTV5Label(%rip), %rax
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movq	24(%rdi), %rsi
	movq	%rdi, %rbx
	movq	%rax, (%rdi)
	leaq	16+_ZTV5Named(%rip), %rax
	movq	%rax, 16(%rdi)
	leaq	.LC0(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	subl	$1, alive(%rip)
	movq	%rbx, %rdi
	popq	%rbx
	.cfi_def_cfa_offset 8
	movl	$32, %esi
	jmp	_ZdlPvm@PLT
	.cfi_endproc
.LFE101:
	.section	.gcc_except_table._ZN5LabelD0Ev,"aG",@progbits,_ZN5LabelD5Ev,comdat
.LLSDA101:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE101-.LLSDACSB101
.LLSDACSB101:
.LLSDACSE101:
	.section	.text._ZN5LabelD0Ev,"axG",@progbits,_ZN5LabelD5Ev,comdat
	.size	_ZN5LabelD0Ev, .-_ZN5LabelD0Ev
	.p2align 4
	.weak	_ZThn16_N5LabelD0Ev
	.type	_ZThn16_N5LabelD0Ev, @function
_ZThn16_N5LabelD0Ev:
.LFB107:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA107
	endbr64
	leaq	16+_ZTV5Label(%rip), %rax
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movq	8(%rdi), %rsi
	movq	%rdi, %rbx
	movq	%rax, -16(%rdi)
	leaq	16+_ZTV5Named(%rip), %rax
	movq	%rax, (%rdi)
	leaq	.LC0(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	subl	$1, alive(%rip)
	leaq	-16(%rbx), %rdi
	popq	%rbx
	.cfi_def_cfa_offset 8
	movl	$32, %esi
	jmp	_ZdlPvm@PLT
	.cfi_endproc
.LFE107:
	.section	.gcc_except_table._ZThn16_N5LabelD0Ev,"aG",@progbits,_ZN5LabelD5Ev,comdat
.LLSDA107:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE107-.LLSDACSB107
.LLSDACSB107:
.LLSDACSE107:
	.section	.text._ZN5LabelD0Ev,"axG",@progbits,_ZN5LabelD5Ev,comdat
	.size	_ZThn16_N5LabelD0Ev, .-_ZThn16_N5LabelD0Ev
	.section	.text._ZN5LabelD2Ev,"axG",@progbits,_ZN5LabelD5Ev,comdat
	.p2align 4
	.weak	_ZThn16_N5LabelD1Ev
	.type	_ZThn16_N5LabelD1Ev, @function
_ZThn16_N5LabelD1Ev:
.LFB109:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA109
	endbr64
	leaq	16+_ZTV5Label(%rip), %rax
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	movq	8(%rdi), %rsi
	movq	%rax, -16(%rdi)
	leaq	16+_ZTV5Named(%rip), %rax
	movq	%rax, (%rdi)
	leaq	.LC0(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	subl	$1, alive(%rip)
	addq	$8, %rsp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE109:
	.section	.gcc_except_table._ZThn16_N5LabelD1Ev,"aG",@progbits,_ZN5LabelD5Ev,comdat
.LLSDA109:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE109-.LLSDACSB109
.LLSDACSB109:
.LLSDACSE109:
	.section	.text._ZN5LabelD2Ev,"axG",@progbits,_ZN5LabelD5Ev,comdat
	.size	_ZThn16_N5LabelD1Ev, .-_ZThn16_N5LabelD1Ev
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC1:
	.string	"-"
.LC2:
	.string	"label"
.LC3:
	.string	"%d %d\n"
.LC4:
	.string	"%s %d %d %d\n"
.LC5:
	.string	"%d\n"
.LC6:
	.string	"%d %d %d\n"
.LC8:
	.string	"%s %s %s\n"
	.section	.text.unlikely,"ax",@progbits
.LCOLDB9:
	.section	.text.startup,"ax",@progbits
.LHOTB9:
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB38:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA38
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movl	$16, %edi
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	xorl	%r13d, %r13d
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
	leaq	80(%rsp), %rbp
	leaq	104(%rsp), %r14
.LEHB0:
	call	_Znwm@PLT
	leaq	16+_ZTV6Square(%rip), %rcx
	movl	$32, %edi
	movq	%rbp, %rbx
	movq	%rcx, (%rax)
	movl	$3, 8(%rax)
	addl	$1, alive(%rip)
	movq	%rax, 80(%rsp)
	call	_Znwm@PLT
	leaq	56+_ZTV5Label(%rip), %rcx
	movl	$8, %edi
	addl	$1, alive(%rip)
	movl	$4, 8(%rax)
	movq	%rax, %r12
	movq	%rcx, %xmm0
	leaq	16+_ZTV5Label(%rip), %rax
	movq	%rax, (%r12)
	leaq	.LC2(%rip), %rax
	movq	%rax, %xmm1
	movq	%r12, 88(%rsp)
	punpcklqdq	%xmm1, %xmm0
	movups	%xmm0, 16(%r12)
	call	_Znwm@PLT
	leaq	16+_ZTV6Twice1(%rip), %rcx
	addl	$1, alive(%rip)
	movq	%rcx, (%rax)
	movq	%rax, 96(%rsp)
.L41:
	movq	(%rbx), %rdi
	addq	$8, %rbx
	movq	(%rdi), %rax
	call	*16(%rax)
	addl	%eax, %r13d
	cmpq	%r14, %rbx
	jne	.L41
	movl	alive(%rip), %edx
	movl	%r13d, %esi
	xorl	%eax, %eax
	movq	%rbp, %r15
	leaq	.LC3(%rip), %rdi
	leaq	_ZTI5Shape(%rip), %r13
	call	printf@PLT
	movq	%rbp, 16(%rsp)
	movq	%r12, 24(%rsp)
.L48:
	movq	(%r15), %rbx
	testq	%rbx, %rbx
	je	.L42
	movq	$-2, %rcx
	leaq	_ZTI5Named(%rip), %rdx
	movq	%r13, %rsi
	movq	%rbx, %rdi
	call	__dynamic_cast@PLT
	xorl	%ecx, %ecx
	movq	%r13, %rsi
	movq	%rbx, %rdi
	leaq	_ZTI6Square(%rip), %rdx
	movq	%rax, %rbp
	call	__dynamic_cast@PLT
	movq	%r13, %rsi
	movq	%rbx, %rdi
	xorl	%ecx, %ecx
	leaq	_ZTI5Label(%rip), %rdx
	movq	%rax, %r12
	call	__dynamic_cast@PLT
	leaq	_ZTS5Label(%rip), %rsi
	movl	$1, %r8d
	movq	%rax, %rdx
	movq	(%rbx), %rax
	movq	-8(%rax), %rax
	movq	8(%rax), %rdi
	cmpq	%rsi, %rdi
	je	.L43
	movq	%rdx, 8(%rsp)
	call	strcmp@PLT
	xorl	%r8d, %r8d
	movq	8(%rsp), %rdx
	testl	%eax, %eax
	sete	%r8b
.L43:
	xorl	%ecx, %ecx
	cmpq	%rdx, %r12
	sete	%cl
	xorl	%edx, %edx
	testq	%r12, %r12
	je	.L45
	movl	8(%r12), %edx
.L45:
	leaq	.LC1(%rip), %rsi
	testq	%rbp, %rbp
	je	.L47
	movq	8(%rbp), %rsi
.L47:
	leaq	.LC4(%rip), %rdi
	xorl	%eax, %eax
	addq	$8, %r15
	call	printf@PLT
	cmpq	%r14, %r15
	jne	.L48
	movq	24(%rsp), %r12
	movq	$-2, %rcx
	movq	%r13, %rsi
	movq	16(%rsp), %rbp
	leaq	_ZTI5Named(%rip), %rdx
	movq	%r12, %rdi
	call	__dynamic_cast@PLT
	movq	%rax, %rbx
	testq	%rax, %rax
	je	.L96
	movq	$-2, %rcx
	movq	%r13, %rdx
	leaq	_ZTI5Named(%rip), %rsi
	movq	%rax, %rdi
	call	__dynamic_cast@PLT
	xorl	%esi, %esi
	cmpq	%rax, %r12
	leaq	.LC5(%rip), %rax
	sete	%sil
	movq	%rax, 8(%rsp)
	movq	%rax, %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movq	(%rbx), %rax
	addq	-16(%rax), %rbx
.L50:
	xorl	%esi, %esi
	movq	8(%rsp), %rdi
	cmpq	%r12, %rbx
	sete	%sil
	xorl	%eax, %eax
	call	printf@PLT
.L52:
	movq	0(%rbp), %rdi
	testq	%rdi, %rdi
	je	.L51
	movq	(%rdi), %rax
	call	*8(%rax)
.L51:
	addq	$8, %rbp
	cmpq	%r14, %rbp
	jne	.L52
	movl	alive(%rip), %esi
	movq	8(%rsp), %rdi
	xorl	%eax, %eax
	leaq	_ZTI4Left(%rip), %r15
	leaq	_ZTI4Root(%rip), %rbx
	call	printf@PLT
	movl	$48, %edi
	call	_Znwm@PLT
	movq	$-1, %rcx
	movq	%r15, %rdx
	movq	%rbx, %rsi
	movl	$7, 40(%rax)
	movq	%rax, %r12
	movl	$1, 8(%rax)
	leaq	32(%r12), %rbp
	movl	$2, 24(%rax)
	leaq	24+_ZTV4Both(%rip), %rax
	movq	%rbp, %rdi
	movq	%rax, (%r12)
	addq	$80, %rax
	movq	%rax, 32(%r12)
	subq	$40, %rax
	movq	%rax, 16(%r12)
	call	__dynamic_cast@PLT
	movq	%rax, %r14
	testq	%rax, %rax
	je	.L71
	leaq	_ZTI5Right(%rip), %r8
	movq	%r15, %rsi
	movq	$-2, %rcx
	movq	%rax, %rdi
	movq	%r8, %rdx
	call	__dynamic_cast@PLT
	movq	%rax, %r15
	xorl	%eax, %eax
	testq	%r15, %r15
	je	.L53
	leaq	_ZTI5Right(%rip), %r8
	movl	$16, %ecx
	leaq	_ZTI4Both(%rip), %rdx
	movq	%r15, %rdi
	movq	%r8, %rsi
	call	__dynamic_cast@PLT
.L53:
	movl	8(%r15), %edx
	movl	8(%r14), %esi
	xorl	%ecx, %ecx
	cmpq	%r12, %rax
	sete	%cl
	leaq	.LC6(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
.LEHE0:
	movq	32(%r12), %rax
	movq	%rbp, %rdi
	leaq	48(%rsp), %r12
	xorl	%ebp, %ebp
	call	*8(%rax)
	leaq	56+_ZTV3Two(%rip), %rax
	movq	%r13, %rsi
	movq	%r12, %rdi
	leaq	-40(%rax), %rcx
	movq	%rax, %xmm2
	leaq	_ZTI6Square(%rip), %rdx
	addl	$2, alive(%rip)
	movq	%rcx, %xmm0
	xorl	%ecx, %ecx
	punpcklqdq	%xmm2, %xmm0
	movaps	%xmm0, 48(%rsp)
	call	__dynamic_cast@PLT
	movq	%r12, %rdi
	leaq	_ZTI6Twice2(%rip), %rdx
	movq	%r13, %rsi
	testq	%rax, %rax
	sete	%bpl
	xorl	%ecx, %ecx
	call	__dynamic_cast@PLT
	movq	%rax, %rdi
	movq	(%rax), %rax
.LEHB1:
	call	*16(%rax)
	movl	%eax, %esi
	movl	%ebp, %edx
	leaq	.LC3(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	leaq	16+_ZTV6Hidden(%rip), %rax
	leaq	64(%rsp), %rdi
	movq	%rbx, %rsi
	movq	$-2, %rcx
	movq	%rax, 64(%rsp)
	movq	.LC7(%rip), %rax
	leaq	_ZTI6Hidden(%rip), %rdx
	movq	%rax, 72(%rsp)
	call	__dynamic_cast@PLT
	xorl	%esi, %esi
	movq	8(%rsp), %rdi
	testq	%rax, %rax
	sete	%sil
	xorl	%eax, %eax
	call	printf@PLT
.LEHE1:
	xorl	%ebp, %ebp
	xorl	%r13d, %r13d
	xorl	%ebx, %ebx
	xorl	%r14d, %r14d
	movl	$8, %edi
	movl	$2, %r15d
	.p2align 4,,10
	.p2align 3
.L54:
.LEHB2:
	call	_Znam@PLT
.LEHE2:
	movq	%rax, %r12
	xorl	%eax, %eax
	testl	%ebx, %ebx
	je	.L97
	.p2align 4,,10
	.p2align 3
.L55:
	movl	0(%r13,%rax), %edx
	movl	%edx, (%r12,%rax)
	addq	$4, %rax
	cmpq	%rax, %rbp
	jne	.L55
.L56:
	movq	%r13, %rdi
	call	_ZdaPv@PLT
.L60:
	addl	$1, %ebx
	movl	%r14d, (%r12,%rbp)
	addq	$4, %rbp
	cmpl	$100, %ebx
	je	.L58
.L67:
	movl	%ebx, %r14d
	imull	%ebx, %r14d
	cmpl	%ebx, %r15d
	jne	.L60
	addl	%r15d, %r15d
	movq	%r12, %r13
	movslq	%r15d, %rdi
	salq	$2, %rdi
	jmp	.L54
	.p2align 4,,10
	.p2align 3
.L97:
	testq	%r13, %r13
	jne	.L56
	movl	%r14d, (%r12,%rbp)
	movl	$1, %ebx
	addq	$4, %rbp
	jmp	.L67
.L58:
	movl	396(%r12), %esi
	movl	$100, %edx
	leaq	.LC3(%rip), %rdi
	xorl	%eax, %eax
.LEHB3:
	call	printf@PLT
	movl	$64, %esi
	movl	$384, %edi
	call	_ZnamSt11align_val_t@PLT
	movl	%eax, %esi
	movq	8(%rsp), %rdi
	movq	%rax, %rbx
	xorl	%eax, %eax
	andl	$63, %esi
	call	printf@PLT
	movq	%rbx, %rdi
	movl	$64, %esi
	call	_ZdaPvSt11align_val_t@PLT
	movq	8+_ZTIi(%rip), %rbx
	xorl	%eax, %eax
	movq	8+_ZTIPKc(%rip), %rdx
	leaq	_ZTS4Both(%rip), %rcx
	leaq	.LC8(%rip), %rdi
	movq	%rbx, %rsi
	call	printf@PLT
	movq	8+_ZTIj(%rip), %rsi
	movl	$1, %eax
	cmpq	%rsi, %rbx
	je	.L61
	movq	%rbx, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	sete	%al
.L61:
	movq	8(%rsp), %r15
	movzbl	%al, %esi
	xorl	%eax, %eax
	movq	%r15, %rdi
	call	printf@PLT
	movabsq	$9223372036854775707, %rax
	leaq	_ZSt7nothrow(%rip), %rbx
	movq	%rax, 32(%rsp)
	movq	32(%rsp), %rdi
	movq	%rbx, %rsi
	call	_ZnamRKSt9nothrow_t@PLT
	xorl	%esi, %esi
	movq	%r15, %rdi
	movq	%rax, 40(%rsp)
	movq	40(%rsp), %rax
	testq	%rax, %rax
	sete	%sil
	xorl	%eax, %eax
	call	printf@PLT
	movl	$100, %edi
	call	_Znam@PLT
	leaq	_Z4morev(%rip), %rdi
	movq	%rax, spare(%rip)
	call	_ZSt15set_new_handlerPFvvE@PLT
	movq	32(%rsp), %rdi
	movq	%rbx, %rsi
	call	_ZnamRKSt9nothrow_t@PLT
	xorl	%esi, %esi
	movl	calls(%rip), %edx
	leaq	.LC3(%rip), %rdi
	movq	%rax, 40(%rsp)
	movq	40(%rsp), %rax
	testq	%rax, %rax
	sete	%sil
	xorl	%eax, %eax
	call	printf@PLT
.LEHE3:
	movq	%r12, %rdi
	call	_ZdaPv@PLT
	subl	$2, alive(%rip)
	movq	104(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L98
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
.L71:
	.cfi_restore_state
	xorl	%r15d, %r15d
	xorl	%eax, %eax
	jmp	.L53
.L96:
	leaq	.LC5(%rip), %rax
	xorl	%esi, %esi
	movq	%rax, 8(%rsp)
	movq	%rax, %rdi
	xorl	%eax, %eax
.LEHB4:
	call	printf@PLT
.LEHE4:
	jmp	.L50
.L98:
	call	__stack_chk_fail@PLT
.L77:
	endbr64
	movq	%rax, %rbx
	jmp	.L63
.L78:
	endbr64
	movq	%rax, %rbx
	jmp	.L62
.L76:
	endbr64
	movq	%rax, %rdi
	jmp	.L65
	.section	.gcc_except_table,"a",@progbits
.LLSDA38:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE38-.LLSDACSB38
.LLSDACSB38:
	.uleb128 .LEHB0-.LFB38
	.uleb128 .LEHE0-.LEHB0
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB1-.LFB38
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L76-.LFB38
	.uleb128 0
	.uleb128 .LEHB2-.LFB38
	.uleb128 .LEHE2-.LEHB2
	.uleb128 .L78-.LFB38
	.uleb128 0
	.uleb128 .LEHB3-.LFB38
	.uleb128 .LEHE3-.LEHB3
	.uleb128 .L77-.LFB38
	.uleb128 0
	.uleb128 .LEHB4-.LFB38
	.uleb128 .LEHE4-.LEHB4
	.uleb128 0
	.uleb128 0
.LLSDACSE38:
	.section	.text.startup
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDAC38
	.type	main.cold, @function
main.cold:
.LFSB38:
.L42:
	.cfi_def_cfa_offset 176
	.cfi_offset 3, -56
	.cfi_offset 6, -48
	.cfi_offset 12, -40
	.cfi_offset 13, -32
	.cfi_offset 14, -24
	.cfi_offset 15, -16
	movq	104(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L99
.LEHB5:
	call	__cxa_bad_typeid@PLT
.L99:
	call	__stack_chk_fail@PLT
.L62:
	movq	%r13, %r12
.L63:
	testq	%r12, %r12
	je	.L64
	movq	%r12, %rdi
	call	_ZdaPv@PLT
.L64:
	movq	%rbx, %rdi
.L65:
	subl	$2, alive(%rip)
	movq	104(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L100
	call	_Unwind_Resume@PLT
.LEHE5:
.L100:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE38:
	.section	.gcc_except_table
.LLSDAC38:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSEC38-.LLSDACSBC38
.LLSDACSBC38:
	.uleb128 .LEHB5-.LCOLDB9
	.uleb128 .LEHE5-.LEHB5
	.uleb128 0
	.uleb128 0
.LLSDACSEC38:
	.section	.text.unlikely
	.section	.text.startup
	.size	main, .-main
	.section	.text.unlikely
	.size	main.cold, .-main.cold
.LCOLDE9:
	.section	.text.startup
.LHOTE9:
	.weak	_ZTS5Shape
	.section	.rodata._ZTS5Shape,"aG",@progbits,_ZTS5Shape,comdat
	.type	_ZTS5Shape, @object
	.size	_ZTS5Shape, 7
_ZTS5Shape:
	.string	"5Shape"
	.weak	_ZTI5Shape
	.section	.data.rel.ro._ZTI5Shape,"awG",@progbits,_ZTI5Shape,comdat
	.align 8
	.type	_ZTI5Shape, @object
	.size	_ZTI5Shape, 16
_ZTI5Shape:
	.quad	_ZTVN10__cxxabiv117__class_type_infoE+16
	.quad	_ZTS5Shape
	.weak	_ZTS5Named
	.section	.rodata._ZTS5Named,"aG",@progbits,_ZTS5Named,comdat
	.type	_ZTS5Named, @object
	.size	_ZTS5Named, 7
_ZTS5Named:
	.string	"5Named"
	.weak	_ZTI5Named
	.section	.data.rel.ro._ZTI5Named,"awG",@progbits,_ZTI5Named,comdat
	.align 8
	.type	_ZTI5Named, @object
	.size	_ZTI5Named, 16
_ZTI5Named:
	.quad	_ZTVN10__cxxabiv117__class_type_infoE+16
	.quad	_ZTS5Named
	.weak	_ZTS6Square
	.section	.rodata._ZTS6Square,"aG",@progbits,_ZTS6Square,comdat
	.align 8
	.type	_ZTS6Square, @object
	.size	_ZTS6Square, 8
_ZTS6Square:
	.string	"6Square"
	.weak	_ZTI6Square
	.section	.data.rel.ro._ZTI6Square,"awG",@progbits,_ZTI6Square,comdat
	.align 8
	.type	_ZTI6Square, @object
	.size	_ZTI6Square, 24
_ZTI6Square:
	.quad	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	_ZTS6Square
	.quad	_ZTI5Shape
	.weak	_ZTS5Label
	.section	.rodata._ZTS5Label,"aG",@progbits,_ZTS5Label,comdat
	.type	_ZTS5Label, @object
	.size	_ZTS5Label, 7
_ZTS5Label:
	.string	"5Label"
	.weak	_ZTI5Label
	.section	.data.rel.ro._ZTI5Label,"awG",@progbits,_ZTI5Label,comdat
	.align 8
	.type	_ZTI5Label, @object
	.size	_ZTI5Label, 56
_ZTI5Label:
	.quad	_ZTVN10__cxxabiv121__vmi_class_type_infoE+16
	.quad	_ZTS5Label
	.long	0
	.long	2
	.quad	_ZTI6Square
	.quad	2
	.quad	_ZTI5Named
	.quad	4098
	.weak	_ZTS4Root
	.section	.rodata._ZTS4Root,"aG",@progbits,_ZTS4Root,comdat
	.type	_ZTS4Root, @object
	.size	_ZTS4Root, 6
_ZTS4Root:
	.string	"4Root"
	.weak	_ZTI4Root
	.section	.data.rel.ro._ZTI4Root,"awG",@progbits,_ZTI4Root,comdat
	.align 8
	.type	_ZTI4Root, @object
	.size	_ZTI4Root, 16
_ZTI4Root:
	.quad	_ZTVN10__cxxabiv117__class_type_infoE+16
	.quad	_ZTS4Root
	.weak	_ZTS4Left
	.section	.rodata._ZTS4Left,"aG",@progbits,_ZTS4Left,comdat
	.type	_ZTS4Left, @object
	.size	_ZTS4Left, 6
_ZTS4Left:
	.string	"4Left"
	.weak	_ZTI4Left
	.section	.data.rel.ro._ZTI4Left,"awG",@progbits,_ZTI4Left,comdat
	.align 8
	.type	_ZTI4Left, @object
	.size	_ZTI4Left, 40
_ZTI4Left:
	.quad	_ZTVN10__cxxabiv121__vmi_class_type_infoE+16
	.quad	_ZTS4Left
	.long	0
	.long	1
	.quad	_ZTI4Root
	.quad	-6141
	.weak	_ZTS5Right
	.section	.rodata._ZTS5Right,"aG",@progbits,_ZTS5Right,comdat
	.type	_ZTS5Right, @object
	.size	_ZTS5Right, 7
_ZTS5Right:
	.string	"5Right"
	.weak	_ZTI5Right
	.section	.data.rel.ro._ZTI5Right,"awG",@progbits,_ZTI5Right,comdat
	.align 8
	.type	_ZTI5Right, @object
	.size	_ZTI5Right, 40
_ZTI5Right:
	.quad	_ZTVN10__cxxabiv121__vmi_class_type_infoE+16
	.quad	_ZTS5Right
	.long	0
	.long	1
	.quad	_ZTI4Root
	.quad	-6141
	.weak	_ZTS4Both
	.section	.rodata._ZTS4Both,"aG",@progbits,_ZTS4Both,comdat
	.type	_ZTS4Both, @object
	.size	_ZTS4Both, 6
_ZTS4Both:
	.string	"4Both"
	.weak	_ZTI4Both
	.section	.data.rel.ro._ZTI4Both,"awG",@progbits,_ZTI4Both,comdat
	.align 8
	.type	_ZTI4Both, @object
	.size	_ZTI4Both, 56
_ZTI4Both:
	.quad	_ZTVN10__cxxabiv121__vmi_class_type_infoE+16
	.quad	_ZTS4Both
	.long	2
	.long	2
	.quad	_ZTI4Left
	.quad	2
	.quad	_ZTI5Right
	.quad	4098
	.weak	_ZTS6Twice1
	.section	.rodata._ZTS6Twice1,"aG",@progbits,_ZTS6Twice1,comdat
	.align 8
	.type	_ZTS6Twice1, @object
	.size	_ZTS6Twice1, 8
_ZTS6Twice1:
	.string	"6Twice1"
	.weak	_ZTI6Twice1
	.section	.data.rel.ro._ZTI6Twice1,"awG",@progbits,_ZTI6Twice1,comdat
	.align 8
	.type	_ZTI6Twice1, @object
	.size	_ZTI6Twice1, 24
_ZTI6Twice1:
	.quad	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	_ZTS6Twice1
	.quad	_ZTI5Shape
	.weak	_ZTS6Twice2
	.section	.rodata._ZTS6Twice2,"aG",@progbits,_ZTS6Twice2,comdat
	.align 8
	.type	_ZTS6Twice2, @object
	.size	_ZTS6Twice2, 8
_ZTS6Twice2:
	.string	"6Twice2"
	.weak	_ZTI6Twice2
	.section	.data.rel.ro._ZTI6Twice2,"awG",@progbits,_ZTI6Twice2,comdat
	.align 8
	.type	_ZTI6Twice2, @object
	.size	_ZTI6Twice2, 24
_ZTI6Twice2:
	.quad	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	_ZTS6Twice2
	.quad	_ZTI5Shape
	.weak	_ZTS3Two
	.section	.rodata._ZTS3Two,"aG",@progbits,_ZTS3Two,comdat
	.type	_ZTS3Two, @object
	.size	_ZTS3Two, 5
_ZTS3Two:
	.string	"3Two"
	.weak	_ZTI3Two
	.section	.data.rel.ro._ZTI3Two,"awG",@progbits,_ZTI3Two,comdat
	.align 8
	.type	_ZTI3Two, @object
	.size	_ZTI3Two, 56
_ZTI3Two:
	.quad	_ZTVN10__cxxabiv121__vmi_class_type_infoE+16
	.quad	_ZTS3Two
	.long	1
	.long	2
	.quad	_ZTI6Twice1
	.quad	2
	.quad	_ZTI6Twice2
	.quad	2050
	.weak	_ZTS6Hidden
	.section	.rodata._ZTS6Hidden,"aG",@progbits,_ZTS6Hidden,comdat
	.align 8
	.type	_ZTS6Hidden, @object
	.size	_ZTS6Hidden, 8
_ZTS6Hidden:
	.string	"6Hidden"
	.weak	_ZTI6Hidden
	.section	.data.rel.ro._ZTI6Hidden,"awG",@progbits,_ZTI6Hidden,comdat
	.align 8
	.type	_ZTI6Hidden, @object
	.size	_ZTI6Hidden, 40
_ZTI6Hidden:
	.quad	_ZTVN10__cxxabiv121__vmi_class_type_infoE+16
	.quad	_ZTS6Hidden
	.long	0
	.long	1
	.quad	_ZTI4Root
	.quad	0
	.weak	_ZTV5Named
	.section	.data.rel.ro.local._ZTV5Named,"awG",@progbits,_ZTV5Named,comdat
	.align 8
	.type	_ZTV5Named, @object
	.size	_ZTV5Named, 32
_ZTV5Named:
	.quad	0
	.quad	_ZTI5Named
	.quad	_ZN5NamedD1Ev
	.quad	_ZN5NamedD0Ev
	.weak	_ZTV6Square
	.section	.data.rel.ro.local._ZTV6Square,"awG",@progbits,_ZTV6Square,comdat
	.align 8
	.type	_ZTV6Square, @object
	.size	_ZTV6Square, 40
_ZTV6Square:
	.quad	0
	.quad	_ZTI6Square
	.quad	_ZN6SquareD1Ev
	.quad	_ZN6SquareD0Ev
	.quad	_ZNK6Square4areaEv
	.weak	_ZTV5Label
	.section	.data.rel.ro.local._ZTV5Label,"awG",@progbits,_ZTV5Label,comdat
	.align 8
	.type	_ZTV5Label, @object
	.size	_ZTV5Label, 72
_ZTV5Label:
	.quad	0
	.quad	_ZTI5Label
	.quad	_ZN5LabelD1Ev
	.quad	_ZN5LabelD0Ev
	.quad	_ZNK6Square4areaEv
	.quad	-16
	.quad	_ZTI5Label
	.quad	_ZThn16_N5LabelD1Ev
	.quad	_ZThn16_N5LabelD0Ev
	.hidden	_ZTC4Both16_5Right
	.weak	_ZTC4Both16_5Right
	.section	.data.rel.ro.local._ZTC4Both16_5Right,"awG",@progbits,_ZTV4Both,comdat
	.align 8
	.type	_ZTC4Both16_5Right, @object
	.size	_ZTC4Both16_5Right, 80
_ZTC4Both16_5Right:
	.quad	16
	.quad	0
	.quad	_ZTI5Right
	.quad	0
	.quad	0
	.quad	-16
	.quad	-16
	.quad	_ZTI5Right
	.quad	0
	.quad	0
	.hidden	_ZTC4Both0_4Left
	.weak	_ZTC4Both0_4Left
	.section	.data.rel.ro.local._ZTC4Both0_4Left,"awG",@progbits,_ZTV4Both,comdat
	.align 8
	.type	_ZTC4Both0_4Left, @object
	.size	_ZTC4Both0_4Left, 80
_ZTC4Both0_4Left:
	.quad	32
	.quad	0
	.quad	_ZTI4Left
	.quad	0
	.quad	0
	.quad	-32
	.quad	-32
	.quad	_ZTI4Left
	.quad	0
	.quad	0
	.weak	_ZTT4Both
	.section	.data.rel.ro.local._ZTT4Both,"awG",@progbits,_ZTV4Both,comdat
	.align 8
	.type	_ZTT4Both, @object
	.size	_ZTT4Both, 56
_ZTT4Both:
	.quad	_ZTV4Both+24
	.quad	_ZTC4Both0_4Left+24
	.quad	_ZTC4Both0_4Left+64
	.quad	_ZTC4Both16_5Right+24
	.quad	_ZTC4Both16_5Right+64
	.quad	_ZTV4Both+104
	.quad	_ZTV4Both+64
	.weak	_ZTV4Both
	.section	.data.rel.ro.local._ZTV4Both,"awG",@progbits,_ZTV4Both,comdat
	.align 8
	.type	_ZTV4Both, @object
	.size	_ZTV4Both, 120
_ZTV4Both:
	.quad	32
	.quad	0
	.quad	_ZTI4Both
	.quad	_ZN4BothD1Ev
	.quad	_ZN4BothD0Ev
	.quad	16
	.quad	-16
	.quad	_ZTI4Both
	.quad	_ZThn16_N4BothD1Ev
	.quad	_ZThn16_N4BothD0Ev
	.quad	-32
	.quad	-32
	.quad	_ZTI4Both
	.quad	_ZTv0_n24_N4BothD1Ev
	.quad	_ZTv0_n24_N4BothD0Ev
	.weak	_ZTV6Twice1
	.section	.data.rel.ro.local._ZTV6Twice1,"awG",@progbits,_ZTV6Twice1,comdat
	.align 8
	.type	_ZTV6Twice1, @object
	.size	_ZTV6Twice1, 40
_ZTV6Twice1:
	.quad	0
	.quad	_ZTI6Twice1
	.quad	_ZN6Twice1D1Ev
	.quad	_ZN6Twice1D0Ev
	.quad	_ZNK6Twice14areaEv
	.weak	_ZTV3Two
	.section	.data.rel.ro.local._ZTV3Two,"awG",@progbits,_ZTV3Two,comdat
	.align 8
	.type	_ZTV3Two, @object
	.size	_ZTV3Two, 80
_ZTV3Two:
	.quad	0
	.quad	_ZTI3Two
	.quad	_ZN3TwoD1Ev
	.quad	_ZN3TwoD0Ev
	.quad	_ZNK6Twice14areaEv
	.quad	-8
	.quad	_ZTI3Two
	.quad	_ZThn8_N3TwoD1Ev
	.quad	_ZThn8_N3TwoD0Ev
	.quad	_ZNK6Twice24areaEv
	.weak	_ZTV6Hidden
	.section	.data.rel.ro.local._ZTV6Hidden,"awG",@progbits,_ZTV6Hidden,comdat
	.align 8
	.type	_ZTV6Hidden, @object
	.size	_ZTV6Hidden, 40
_ZTV6Hidden:
	.quad	0
	.quad	_ZTI6Hidden
	.quad	_ZN6HiddenD1Ev
	.quad	_ZN6HiddenD0Ev
	.quad	_ZN6Hidden1fEv
	.globl	spare
	.bss
	.align 8
	.type	spare, @object
	.size	spare, 8
spare:
	.zero	8
	.globl	calls
	.align 4
	.type	calls, @object
	.size	calls, 4
calls:
	.zero	4
	.globl	alive
	.align 4
	.type	alive, @object
	.size	alive, 4
alive:
	.zero	4
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC7:
	.long	7
	.long	3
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
