# exit: 3
	.text
	.file	"globals.cpp"
	.section	.text._ZN1AD2Ev,"axG",@progbits,_ZN1AD2Ev,comdat
	.weak	_ZN1AD2Ev                       # -- Begin function _ZN1AD2Ev
	.p2align	4, 0x90
	.type	_ZN1AD2Ev,@function
_ZN1AD2Ev:                              # @_ZN1AD2Ev
	.cfi_startproc
# %bb.0:
	movl	(%rdi), %esi
	movl	$.L.str.7, %edi
	xorl	%eax, %eax
	jmp	printf                          # TAILCALL
.Lfunc_end0:
	.size	_ZN1AD2Ev, .Lfunc_end0-_ZN1AD2Ev
	.cfi_endproc
                                        # -- End function
	.text
	.globl	_Z1fv                           # -- Begin function _Z1fv
	.p2align	4, 0x90
	.type	_Z1fv,@function
_Z1fv:                                  # @_Z1fv
	.cfi_startproc
# %bb.0:
	movzbl	_ZGVZ1fvE1l(%rip), %eax
	testb	%al, %al
	je	.LBB1_1
# %bb.4:
	movl	_ZZ1fvE1l(%rip), %eax
	retq
.LBB1_1:
	pushq	%rax
	.cfi_def_cfa_offset 16
	movl	$_ZGVZ1fvE1l, %edi
	callq	__cxa_guard_acquire
	testl	%eax, %eax
	je	.LBB1_3
# %bb.2:
	movl	$9, _ZZ1fvE1l(%rip)
	movl	$.L.str.6, %edi
	movl	$9, %esi
	xorl	%eax, %eax
	callq	printf
	movl	$_ZN1AD2Ev, %edi
	movl	$_ZZ1fvE1l, %esi
	movl	$__dso_handle, %edx
	callq	__cxa_atexit
	movl	$_ZGVZ1fvE1l, %edi
	callq	__cxa_guard_release
.LBB1_3:
	addq	$8, %rsp
	.cfi_def_cfa_offset 8
	movl	_ZZ1fvE1l(%rip), %eax
	retq
.Lfunc_end1:
	.size	_Z1fv, .Lfunc_end1-_Z1fv
	.cfi_endproc
                                        # -- End function
	.p2align	4, 0x90                         # -- Begin function _ZL5firstv
	.type	_ZL5firstv,@function
_ZL5firstv:                             # @_ZL5firstv
	.cfi_startproc
# %bb.0:
	movl	$.Lstr, %edi
	jmp	puts@PLT                        # TAILCALL
.Lfunc_end2:
	.size	_ZL5firstv, .Lfunc_end2-_ZL5firstv
	.cfi_endproc
                                        # -- End function
	.p2align	4, 0x90                         # -- Begin function _ZL5plainv
	.type	_ZL5plainv,@function
_ZL5plainv:                             # @_ZL5plainv
	.cfi_startproc
# %bb.0:
	movl	$.Lstr.8, %edi
	jmp	puts@PLT                        # TAILCALL
.Lfunc_end3:
	.size	_ZL5plainv, .Lfunc_end3-_ZL5plainv
	.cfi_endproc
                                        # -- End function
	.p2align	4, 0x90                         # -- Begin function _ZL3byev
	.type	_ZL3byev,@function
_ZL3byev:                               # @_ZL3byev
	.cfi_startproc
# %bb.0:
	movl	$.Lstr.9, %edi
	jmp	puts@PLT                        # TAILCALL
.Lfunc_end4:
	.size	_ZL3byev, .Lfunc_end4-_ZL3byev
	.cfi_endproc
                                        # -- End function
	.p2align	4, 0x90                         # -- Begin function _ZL4lastv
	.type	_ZL4lastv,@function
_ZL4lastv:                              # @_ZL4lastv
	.cfi_startproc
# %bb.0:
	movl	$.Lstr.10, %edi
	jmp	puts@PLT                        # TAILCALL
.Lfunc_end5:
	.size	_ZL4lastv, .Lfunc_end5-_ZL4lastv
	.cfi_endproc
                                        # -- End function
	.globl	main                            # -- Begin function main
	.p2align	4, 0x90
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	pushq	%rax
	.cfi_def_cfa_offset 32
	.cfi_offset %rbx, -24
	.cfi_offset %rbp, -16
	movl	a(%rip), %esi
	movl	_ZL1b(%rip), %edx
	movzbl	_ZGVZ1fvE1l(%rip), %eax
	testb	%al, %al
	je	.LBB6_1
.LBB6_3:
	movl	_ZZ1fvE1l(%rip), %ecx
	movl	$.L.str.5, %edi
	xorl	%eax, %eax
	callq	printf
	movl	$3, %eax
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	retq
.LBB6_1:
	.cfi_def_cfa_offset 32
	movl	$_ZGVZ1fvE1l, %edi
	movl	%esi, %ebx
	movl	%edx, %ebp
	callq	__cxa_guard_acquire
	movl	%ebp, %edx
	movl	%ebx, %esi
	testl	%eax, %eax
	je	.LBB6_3
# %bb.2:
	movl	$9, _ZZ1fvE1l(%rip)
	movl	$.L.str.6, %edi
	movl	$9, %esi
	xorl	%eax, %eax
	callq	printf
	movl	$_ZN1AD2Ev, %edi
	movl	$_ZZ1fvE1l, %esi
	movl	$__dso_handle, %edx
	callq	__cxa_atexit
	movl	$_ZGVZ1fvE1l, %edi
	callq	__cxa_guard_release
	movl	%ebp, %edx
	movl	%ebx, %esi
	jmp	.LBB6_3
.Lfunc_end6:
	.size	main, .Lfunc_end6-main
	.cfi_endproc
                                        # -- End function
	.section	.text.startup,"ax",@progbits
	.p2align	4, 0x90                         # -- Begin function _GLOBAL__sub_I_globals.cpp
	.type	_GLOBAL__sub_I_globals.cpp,@function
_GLOBAL__sub_I_globals.cpp:             # @_GLOBAL__sub_I_globals.cpp
	.cfi_startproc
# %bb.0:
	pushq	%rax
	.cfi_def_cfa_offset 16
	movl	$7, a(%rip)
	movl	$.L.str.6, %edi
	movl	$7, %esi
	xorl	%eax, %eax
	callq	printf
	movl	$_ZN1AD2Ev, %edi
	movl	$a, %esi
	movl	$__dso_handle, %edx
	callq	__cxa_atexit
	movl	$8, _ZL1b(%rip)
	movl	$.L.str.6, %edi
	movl	$8, %esi
	xorl	%eax, %eax
	callq	printf
	movl	$_ZN1AD2Ev, %edi
	movl	$_ZL1b, %esi
	movl	$__dso_handle, %edx
	popq	%rax
	.cfi_def_cfa_offset 8
	jmp	__cxa_atexit                    # TAILCALL
.Lfunc_end7:
	.size	_GLOBAL__sub_I_globals.cpp, .Lfunc_end7-_GLOBAL__sub_I_globals.cpp
	.cfi_endproc
                                        # -- End function
	.type	a,@object                       # @a
	.bss
	.globl	a
	.p2align	2, 0x0
a:
	.zero	4
	.size	a, 4

	.hidden	__dso_handle
	.type	_ZL1b,@object                   # @_ZL1b
	.local	_ZL1b
	.comm	_ZL1b,4,4
	.type	_ZZ1fvE1l,@object               # @_ZZ1fvE1l
	.local	_ZZ1fvE1l
	.comm	_ZZ1fvE1l,4,4
	.type	_ZGVZ1fvE1l,@object             # @_ZGVZ1fvE1l
	.local	_ZGVZ1fvE1l
	.comm	_ZGVZ1fvE1l,8,8
	.type	.L.str.5,@object                # @.str.5
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.5:
	.asciz	"main %d %d %d\n"
	.size	.L.str.5, 15

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"A%d\n"
	.size	.L.str.6, 5

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"~A%d\n"
	.size	.L.str.7, 6

	.section	.init_array.101,"aw",@init_array
	.p2align	3, 0x0
	.quad	_ZL5firstv
	.section	.init_array,"aw",@init_array
	.p2align	3, 0x0
	.quad	_ZL5plainv
	.quad	_GLOBAL__sub_I_globals.cpp
	.section	.fini_array.101,"aw",@fini_array
	.p2align	3, 0x0
	.quad	_ZL4lastv
	.section	.fini_array,"aw",@fini_array
	.p2align	3, 0x0
	.quad	_ZL3byev
	.type	.Lstr,@object                   # @str
	.section	.rodata.str1.1,"aMS",@progbits,1
.Lstr:
	.asciz	"first"
	.size	.Lstr, 6

	.type	.Lstr.8,@object                 # @str.8
.Lstr.8:
	.asciz	"plain"
	.size	.Lstr.8, 6

	.type	.Lstr.9,@object                 # @str.9
.Lstr.9:
	.asciz	"bye"
	.size	.Lstr.9, 4

	.type	.Lstr.10,@object                # @str.10
.Lstr.10:
	.asciz	"last"
	.size	.Lstr.10, 5

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym _ZL5firstv
	.addrsig_sym _ZL5plainv
	.addrsig_sym _ZL3byev
	.addrsig_sym _ZL4lastv
	.addrsig_sym _GLOBAL__sub_I_globals.cpp
	.addrsig_sym a
	.addrsig_sym __dso_handle
	.addrsig_sym _ZL1b
	.addrsig_sym _ZZ1fvE1l
	.addrsig_sym _ZGVZ1fvE1l
