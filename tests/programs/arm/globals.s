# exit: 3
	.text
	.syntax unified
	.eabi_attribute	67, "2.09"	@ Tag_conformance
	.eabi_attribute	6, 10	@ Tag_CPU_arch
	.eabi_attribute	7, 65	@ Tag_CPU_arch_profile
	.eabi_attribute	8, 1	@ Tag_ARM_ISA_use
	.eabi_attribute	9, 2	@ Tag_THUMB_ISA_use
	.fpu	vfpv3-d16
	.eabi_attribute	34, 1	@ Tag_CPU_unaligned_access
	.eabi_attribute	17, 1	@ Tag_ABI_PCS_GOT_use
	.eabi_attribute	20, 1	@ Tag_ABI_FP_denormal
	.eabi_attribute	21, 0	@ Tag_ABI_FP_exceptions
	.eabi_attribute	23, 3	@ Tag_ABI_FP_number_model
	.eabi_attribute	24, 1	@ Tag_ABI_align_needed
	.eabi_attribute	25, 1	@ Tag_ABI_align_preserved
	.eabi_attribute	28, 1	@ Tag_ABI_VFP_args
	.eabi_attribute	38, 1	@ Tag_ABI_FP_16bit_format
	.eabi_attribute	18, 4	@ Tag_ABI_PCS_wchar_t
	.eabi_attribute	26, 2	@ Tag_ABI_enum_size
	.eabi_attribute	14, 0	@ Tag_ABI_PCS_R9_use
	.file	"globals.cpp"
	.section	.text._ZN1AD2Ev,"axG",%progbits,_ZN1AD2Ev,comdat
	.weak	_ZN1AD2Ev                       @ -- Begin function _ZN1AD2Ev
	.p2align	2
	.type	_ZN1AD2Ev,%function
	.code	32                              @ @_ZN1AD2Ev
_ZN1AD2Ev:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r4, r0
	ldr	r1, [r0]
	movw	r0, :lower16:.L.str.7
	movt	r0, :upper16:.L.str.7
	bl	printf
	mov	r0, r4
	pop	{r4, pc}
.Lfunc_end0:
	.size	_ZN1AD2Ev, .Lfunc_end0-_ZN1AD2Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.text
	.globl	_Z1fv                           @ -- Begin function _Z1fv
	.p2align	2
	.type	_Z1fv,%function
	.code	32                              @ @_Z1fv
_Z1fv:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	movw	r0, :lower16:_ZGVZ1fvE1l
	movt	r0, :upper16:_ZGVZ1fvE1l
	ldrb	r0, [r0]
	dmb	ish
	tst	r0, #1
	movw	r4, :lower16:_ZZ1fvE1l
	movt	r4, :upper16:_ZZ1fvE1l
	beq	.LBB1_2
.LBB1_1:
	ldr	r0, [r4]
	pop	{r4, pc}
.LBB1_2:
	movw	r0, :lower16:_ZGVZ1fvE1l
	movt	r0, :upper16:_ZGVZ1fvE1l
	bl	__cxa_guard_acquire
	cmp	r0, #0
	beq	.LBB1_1
@ %bb.3:
	mov	r0, #9
	str	r0, [r4]
	movw	r0, :lower16:.L.str.6
	movt	r0, :upper16:.L.str.6
	mov	r1, #9
	bl	printf
	movw	r0, :lower16:_ZN1AD2Ev
	movt	r0, :upper16:_ZN1AD2Ev
	movw	r2, :lower16:__dso_handle
	movt	r2, :upper16:__dso_handle
	mov	r1, r4
	bl	__cxa_atexit
	movw	r0, :lower16:_ZGVZ1fvE1l
	movt	r0, :upper16:_ZGVZ1fvE1l
	bl	__cxa_guard_release
	ldr	r0, [r4]
	pop	{r4, pc}
.Lfunc_end1:
	.size	_Z1fv, .Lfunc_end1-_Z1fv
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL5firstv
	.type	_ZL5firstv,%function
	.code	32                              @ @_ZL5firstv
_ZL5firstv:
	.fnstart
@ %bb.0:
	movw	r0, :lower16:.Lstr
	movt	r0, :upper16:.Lstr
	b	puts
.Lfunc_end2:
	.size	_ZL5firstv, .Lfunc_end2-_ZL5firstv
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL5plainv
	.type	_ZL5plainv,%function
	.code	32                              @ @_ZL5plainv
_ZL5plainv:
	.fnstart
@ %bb.0:
	movw	r0, :lower16:.Lstr.8
	movt	r0, :upper16:.Lstr.8
	b	puts
.Lfunc_end3:
	.size	_ZL5plainv, .Lfunc_end3-_ZL5plainv
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL3byev
	.type	_ZL3byev,%function
	.code	32                              @ @_ZL3byev
_ZL3byev:
	.fnstart
@ %bb.0:
	movw	r0, :lower16:.Lstr.9
	movt	r0, :upper16:.Lstr.9
	b	puts
.Lfunc_end4:
	.size	_ZL3byev, .Lfunc_end4-_ZL3byev
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL4lastv
	.type	_ZL4lastv,%function
	.code	32                              @ @_ZL4lastv
_ZL4lastv:
	.fnstart
@ %bb.0:
	movw	r0, :lower16:.Lstr.10
	movt	r0, :upper16:.Lstr.10
	b	puts
.Lfunc_end5:
	.size	_ZL4lastv, .Lfunc_end5-_ZL4lastv
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	movw	r0, :lower16:a
	movt	r0, :upper16:a
	movw	r1, :lower16:_ZL1b
	movt	r1, :upper16:_ZL1b
	ldr	r2, [r1]
	ldr	r1, [r0]
	movw	r0, :lower16:_ZGVZ1fvE1l
	movt	r0, :upper16:_ZGVZ1fvE1l
	ldrb	r0, [r0]
	dmb	ish
	tst	r0, #1
	movw	r4, :lower16:_ZZ1fvE1l
	movt	r4, :upper16:_ZZ1fvE1l
	beq	.LBB6_2
.LBB6_1:
	ldr	r3, [r4]
	movw	r0, :lower16:.L.str.5
	movt	r0, :upper16:.L.str.5
	bl	printf
	mov	r0, #3
	pop	{r4, r5, r6, pc}
.LBB6_2:
	movw	r0, :lower16:_ZGVZ1fvE1l
	movt	r0, :upper16:_ZGVZ1fvE1l
	mov	r5, r2
	mov	r6, r1
	bl	__cxa_guard_acquire
	mov	r1, r6
	mov	r2, r5
	cmp	r0, #0
	beq	.LBB6_1
@ %bb.3:
	mov	r0, #9
	str	r0, [r4]
	movw	r0, :lower16:.L.str.6
	movt	r0, :upper16:.L.str.6
	mov	r1, #9
	bl	printf
	movw	r0, :lower16:_ZN1AD2Ev
	movt	r0, :upper16:_ZN1AD2Ev
	movw	r2, :lower16:__dso_handle
	movt	r2, :upper16:__dso_handle
	mov	r1, r4
	bl	__cxa_atexit
	movw	r0, :lower16:_ZGVZ1fvE1l
	movt	r0, :upper16:_ZGVZ1fvE1l
	bl	__cxa_guard_release
	mov	r1, r6
	mov	r2, r5
	b	.LBB6_1
.Lfunc_end6:
	.size	main, .Lfunc_end6-main
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text.startup,"ax",%progbits
	.p2align	2                               @ -- Begin function _GLOBAL__sub_I_globals.cpp
	.type	_GLOBAL__sub_I_globals.cpp,%function
	.code	32                              @ @_GLOBAL__sub_I_globals.cpp
_GLOBAL__sub_I_globals.cpp:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	movw	r4, :lower16:a
	movt	r4, :upper16:a
	mov	r0, #7
	str	r0, [r4]
	movw	r5, :lower16:.L.str.6
	movt	r5, :upper16:.L.str.6
	mov	r0, r5
	mov	r1, #7
	bl	printf
	movw	r6, :lower16:_ZN1AD2Ev
	movt	r6, :upper16:_ZN1AD2Ev
	movw	r7, :lower16:__dso_handle
	movt	r7, :upper16:__dso_handle
	mov	r0, r6
	mov	r1, r4
	mov	r2, r7
	bl	__cxa_atexit
	movw	r4, :lower16:_ZL1b
	movt	r4, :upper16:_ZL1b
	mov	r0, #8
	str	r0, [r4]
	mov	r0, r5
	mov	r1, #8
	bl	printf
	mov	r0, r6
	mov	r1, r4
	mov	r2, r7
	pop	{r4, r5, r6, r7, r11, lr}
	b	__cxa_atexit
.Lfunc_end7:
	.size	_GLOBAL__sub_I_globals.cpp, .Lfunc_end7-_GLOBAL__sub_I_globals.cpp
	.cantunwind
	.fnend
                                        @ -- End function
	.type	a,%object                       @ @a
	.bss
	.globl	a
	.p2align	2, 0x0
a:
	.zero	4
	.size	a, 4

	.hidden	__dso_handle
	.type	_ZL1b,%object                   @ @_ZL1b
	.local	_ZL1b
	.comm	_ZL1b,4,4
	.type	_ZZ1fvE1l,%object               @ @_ZZ1fvE1l
	.local	_ZZ1fvE1l
	.comm	_ZZ1fvE1l,4,4
	.type	_ZGVZ1fvE1l,%object             @ @_ZGVZ1fvE1l
	.local	_ZGVZ1fvE1l
	.comm	_ZGVZ1fvE1l,4,4
	.type	.L.str.5,%object                @ @.str.5
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.5:
	.asciz	"main %d %d %d\n"
	.size	.L.str.5, 15

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"A%d\n"
	.size	.L.str.6, 5

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"~A%d\n"
	.size	.L.str.7, 6

	.section	.init_array.101,"aw",%init_array
	.p2align	2, 0x0
	.long	_ZL5firstv(target1)
	.section	.init_array,"aw",%init_array
	.p2align	2, 0x0
	.long	_ZL5plainv(target1)
	.long	_GLOBAL__sub_I_globals.cpp(target1)
	.section	.fini_array.101,"aw",%fini_array
	.p2align	2, 0x0
	.long	_ZL4lastv(target1)
	.section	.fini_array,"aw",%fini_array
	.p2align	2, 0x0
	.long	_ZL3byev(target1)
	.type	.Lstr,%object                   @ @str
	.section	.rodata.str1.1,"aMS",%progbits,1
.Lstr:
	.asciz	"first"
	.size	.Lstr, 6

	.type	.Lstr.8,%object                 @ @str.8
.Lstr.8:
	.asciz	"plain"
	.size	.Lstr.8, 6

	.type	.Lstr.9,%object                 @ @str.9
.Lstr.9:
	.asciz	"bye"
	.size	.Lstr.9, 4

	.type	.Lstr.10,%object                @ @str.10
.Lstr.10:
	.asciz	"last"
	.size	.Lstr.10, 5

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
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
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals
