	.text
	.syntax unified
	.eabi_attribute	67, "2.09"	@ Tag_conformance
	.eabi_attribute	6, 10	@ Tag_CPU_arch
	.eabi_attribute	7, 65	@ Tag_CPU_arch_profile
	.eabi_attribute	8, 1	@ Tag_ARM_ISA_use
	.eabi_attribute	9, 2	@ Tag_THUMB_ISA_use
	.eabi_attribute	34, 1	@ Tag_CPU_unaligned_access
	.eabi_attribute	15, 1	@ Tag_ABI_PCS_RW_data
	.eabi_attribute	16, 1	@ Tag_ABI_PCS_RO_data
	.eabi_attribute	17, 2	@ Tag_ABI_PCS_GOT_use
	.eabi_attribute	20, 1	@ Tag_ABI_FP_denormal
	.eabi_attribute	21, 0	@ Tag_ABI_FP_exceptions
	.eabi_attribute	23, 3	@ Tag_ABI_FP_number_model
	.eabi_attribute	24, 1	@ Tag_ABI_align_needed
	.eabi_attribute	25, 1	@ Tag_ABI_align_preserved
	.eabi_attribute	38, 1	@ Tag_ABI_FP_16bit_format
	.eabi_attribute	18, 4	@ Tag_ABI_PCS_wchar_t
	.eabi_attribute	26, 2	@ Tag_ABI_enum_size
	.eabi_attribute	14, 0	@ Tag_ABI_PCS_R9_use
	.file	"rounding.c"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#188
	sub	sp, sp, #188
	ldr	r5, .LCPI0_0
	mov	r7, #0
	ldr	r4, .LCPI0_1
.LPC0_0:
	add	r5, pc, r5
.LPC0_1:
	add	r4, pc, r4
.LBB0_1:                                @ =>This Loop Header: Depth=1
                                        @     Child Loop BB0_2 Depth 2
	ldr	r0, .LCPI0_2
.LPC0_2:
	add	r0, pc, r0
	ldr	r6, [r0, r7, lsl #2]
	mov	r0, r6
	bl	fesetround
	mov	r2, r0
	ldr	r0, .LCPI0_3
	str	r7, [sp, #32]                   @ 4-byte Spill
.LPC0_3:
	add	r0, pc, r0
	ldr	r1, [r0, r7, lsl #2]
	ldr	r0, .LCPI0_4
.LPC0_4:
	add	r0, pc, r0
	bl	printf
	bl	fegetround
	sub	r0, r0, r6
	clz	r0, r0
	lsr	r1, r0, #5
	ldr	r0, .LCPI0_5
.LPC0_5:
	add	r0, pc, r0
	bl	printf
	mov	r11, #0
.LBB0_2:                                @   Parent Loop BB0_1 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldr	r6, [r5, -r11, lsl #2]
	mov	r1, #0
	mov	r0, r6
	bl	strtod
	mov	r8, r0
	mov	r9, r1
	mov	r0, r6
	mov	r1, #0
	bl	strtof
	str	r0, [sp]
	mov	r0, r4
	mov	r1, r6
	mov	r2, r8
	mov	r3, r9
	bl	printf
	sub	r11, r11, #1
	cmn	r11, #15
	bne	.LBB0_2
@ %bb.3:                                @   in Loop: Header=BB0_1 Depth=1
	mov	r0, #1069547520
	mov	r9, r5
	mov	r5, #0
	stmib	sp, {r0, r5}
	mov	r2, #0
	str	r5, [sp]
	mov	r3, #1069547520
	str	r0, [sp, #12]
	str	r5, [sp, #16]
	str	r0, [sp, #20]
	str	r5, [sp, #24]
	str	r0, [sp, #28]
	ldr	r8, .LCPI0_6
.LPC0_6:
	add	r8, pc, r8
	mov	r0, r8
	bl	printf
	movw	r3, #0
	mov	r0, r8
	movt	r3, #49088
	mov	r2, #0
	str	r5, [sp]
	stmib	sp, {r3, r5}
	str	r3, [sp, #12]
	str	r5, [sp, #16]
	str	r3, [sp, #20]
	str	r5, [sp, #24]
	str	r3, [sp, #28]
	bl	printf
	movw	r3, #0
	mov	r0, r8
	movt	r3, #16388
	mov	r2, #0
	str	r5, [sp]
	stmib	sp, {r3, r5}
	str	r3, [sp, #12]
	str	r5, [sp, #16]
	str	r3, [sp, #20]
	str	r5, [sp, #24]
	str	r3, [sp, #28]
	bl	printf
	movw	r3, #0
	mov	r0, r8
	movt	r3, #49156
	mov	r2, #0
	str	r5, [sp]
	stmib	sp, {r3, r5}
	str	r3, [sp, #12]
	str	r5, [sp, #16]
	str	r3, [sp, #20]
	str	r5, [sp, #24]
	str	r3, [sp, #28]
	bl	printf
	movw	r6, #54933
	movw	r3, #11787
	movt	r6, #59430
	movt	r3, #15889
	mov	r0, r8
	mov	r2, r6
	str	r6, [sp]
	stmib	sp, {r3, r6}
	str	r3, [sp, #12]
	str	r6, [sp, #16]
	str	r3, [sp, #20]
	str	r6, [sp, #24]
	str	r3, [sp, #28]
	bl	printf
	movw	r3, #11787
	mov	r0, r8
	movt	r3, #48657
	mov	r2, r6
	str	r6, [sp]
	stmib	sp, {r3, r6}
	str	r3, [sp, #12]
	str	r6, [sp, #16]
	str	r3, [sp, #20]
	str	r6, [sp, #24]
	str	r3, [sp, #28]
	bl	printf
	movw	r2, #57672
	movw	r3, #16302
	movt	r2, #5242
	movt	r3, #16527
	mov	r0, r8
	str	r2, [sp]
	str	r3, [sp, #4]
	str	r2, [sp, #8]
	str	r3, [sp, #12]
	str	r2, [sp, #16]
	str	r3, [sp, #20]
	str	r2, [sp, #24]
	str	r3, [sp, #28]
	bl	printf
	movw	r3, #0
	mov	r0, r8
	movt	r3, #16424
	mov	r2, #0
	str	r5, [sp]
	stmib	sp, {r3, r5}
	str	r3, [sp, #12]
	str	r5, [sp, #16]
	str	r5, [sp, #24]
	mov	r5, r9
	str	r3, [sp, #20]
	str	r3, [sp, #28]
	bl	printf
	mov	r0, #31
	bl	feclearexcept
	ldr	r10, .LCPI0_7
	mov	r1, #0
.LPC0_7:
	add	r10, pc, r10
	mov	r0, r10
	bl	strtod
	mov	r0, #31
	bl	fetestexcept
	ldr	r1, .LCPI0_8
	tst	r0, #16
	ldr	r6, .LCPI0_9
	ldr	r11, .LCPI0_10
.LPC0_8:
	add	r1, pc, r1
	ldr	r9, .LCPI0_11
.LPC0_9:
	add	r6, pc, r6
.LPC0_10:
	add	r11, pc, r11
.LPC0_11:
	add	r9, pc, r9
	moveq	r1, r6
	tst	r0, #8
	mov	r2, r11
	moveq	r2, r6
	tst	r0, #4
	mov	r3, r9
	str	r1, [sp, #8]
	moveq	r3, r6
	str	r2, [sp, #4]
	str	r3, [sp]
	tst	r0, #1
	ldr	r7, .LCPI0_12
	mov	r1, r10
	ldr	r4, .LCPI0_13
.LPC0_12:
	add	r7, pc, r7
.LPC0_13:
	add	r4, pc, r4
	mov	r2, r7
	moveq	r2, r6
	tst	r0, #2
	ldr	r0, .LCPI0_14
	mov	r3, r4
	moveq	r3, r6
.LPC0_14:
	add	r0, pc, r0
	bl	printf
	mov	r0, #31
	bl	feclearexcept
	ldr	r10, .LCPI0_15
	mov	r1, #0
.LPC0_15:
	add	r10, pc, r10
	mov	r0, r10
	bl	strtod
	mov	r0, #31
	bl	fetestexcept
	ldr	r8, .LCPI0_16
	tst	r0, #16
	mov	r2, r11
	mov	r3, r9
.LPC0_16:
	add	r8, pc, r8
	mov	r1, r8
	moveq	r1, r6
	tst	r0, #8
	moveq	r2, r6
	tst	r0, #4
	moveq	r3, r6
	str	r2, [sp, #4]
	str	r3, [sp]
	tst	r0, #1
	mov	r2, r7
	str	r1, [sp, #8]
	moveq	r2, r6
	tst	r0, #2
	ldr	r0, .LCPI0_17
	mov	r3, r4
	moveq	r3, r6
	mov	r1, r10
.LPC0_17:
	add	r0, pc, r0
	bl	printf
	mov	r0, #31
	bl	feclearexcept
	ldr	r10, .LCPI0_18
	mov	r1, #0
.LPC0_18:
	add	r10, pc, r10
	mov	r0, r10
	bl	strtod
	mov	r0, #31
	bl	fetestexcept
	tst	r0, #16
	mov	r1, r8
	moveq	r1, r6
	tst	r0, #8
	mov	r2, r11
	mov	r3, r9
	moveq	r2, r6
	tst	r0, #4
	moveq	r3, r6
	str	r2, [sp, #4]
	str	r3, [sp]
	tst	r0, #1
	mov	r2, r7
	str	r1, [sp, #8]
	moveq	r2, r6
	tst	r0, #2
	ldr	r0, .LCPI0_19
	mov	r3, r4
	moveq	r3, r6
	mov	r1, r10
.LPC0_19:
	add	r0, pc, r0
	bl	printf
	mov	r0, #31
	bl	feclearexcept
	ldr	r10, .LCPI0_20
	mov	r1, #0
.LPC0_20:
	add	r10, pc, r10
	mov	r0, r10
	bl	strtod
	mov	r0, #31
	bl	fetestexcept
	tst	r0, #16
	mov	r2, r11
	moveq	r8, r6
	tst	r0, #8
	moveq	r2, r6
	tst	r0, #4
	moveq	r9, r6
	stmib	sp, {r2, r8}
	tst	r0, #1
	str	r9, [sp]
	moveq	r7, r6
	tst	r0, #2
	ldr	r0, .LCPI0_21
	mov	r3, r4
	mov	r8, r4
	ldr	r4, .LCPI0_22
.LPC0_21:
	add	r0, pc, r0
	moveq	r3, r6
	mov	r1, r10
	mov	r2, r7
.LPC0_22:
	add	r4, pc, r4
	bl	printf
	mov	r0, #31
	bl	feclearexcept
	ldr	r7, [sp, #32]                   @ 4-byte Reload
	add	r7, r7, #1
	cmp	r7, #4
	bne	.LBB0_1
@ %bb.4:
	mov	r0, #0
	mov	r10, r8
	mov	r8, #0
	bl	fesetround
	mov	r0, #5
	bl	fesetround
	mov	r1, r0
	cmp	r0, #0
	ldr	r0, .LCPI0_23
	movwne	r1, #1
.LPC0_23:
	add	r0, pc, r0
	bl	printf
	ldr	r4, .LCPI0_24
.LPC0_24:
	add	r4, pc, r4
	mov	r0, r4
	bl	nan
	mov	r11, r0
	ldr	r0, .LCPI0_25
	mov	r7, r1
.LPC0_25:
	add	r0, pc, r0
	bl	nan
	mov	r5, r0
	ldr	r0, .LCPI0_26
	mov	r6, r1
.LPC0_26:
	add	r0, pc, r0
	bl	nanf
	stm	sp, {r5, r6}
	mov	r2, r11
	mov	r3, r7
	str	r0, [sp, #8]
	ldr	r0, .LCPI0_27
.LPC0_27:
	add	r0, pc, r0
	bl	printf
	mov	r0, #3
	bl	feraiseexcept
	add	r7, sp, #40
	mov	r1, #2
	mov	r0, r7
	bl	fegetexceptflag
	mov	r0, #31
	bl	fetestexcept
	ldr	r6, .LCPI0_28
	tst	r0, #16
	ldr	r5, .LCPI0_29
	ldr	r11, .LCPI0_30
.LPC0_28:
	add	r6, pc, r6
.LPC0_29:
	add	r5, pc, r5
	mov	r1, r6
.LPC0_30:
	add	r11, pc, r11
	moveq	r1, r4
	tst	r0, #8
	mov	r2, r5
	mov	r3, r11
	moveq	r2, r4
	tst	r0, #4
	moveq	r3, r4
	str	r2, [sp, #4]
	str	r3, [sp]
	tst	r0, #1
	str	r1, [sp, #8]
	mov	r3, r10
	ldr	r2, .LCPI0_31
.LPC0_31:
	add	r2, pc, r2
	moveq	r2, r4
	tst	r0, #2
	ldr	r0, .LCPI0_32
	moveq	r3, r4
	ldr	r1, .LCPI0_33
.LPC0_32:
	add	r0, pc, r0
.LPC0_33:
	add	r1, pc, r1
	bl	printf
	mov	r0, #31
	bl	feclearexcept
	mov	r0, r7
	mov	r1, #3
	bl	fesetexceptflag
	mov	r0, #31
	bl	fetestexcept
	tst	r0, #16
	mov	r1, r6
	moveq	r1, r4
	mov	r2, r5
	tst	r0, #8
	mov	r3, r11
	moveq	r2, r4
	tst	r0, #4
	moveq	r3, r4
	str	r2, [sp, #4]
	str	r3, [sp]
	tst	r0, #1
	str	r1, [sp, #8]
	mov	r3, r10
	ldr	r2, .LCPI0_34
	mov	r5, r11
	ldr	r1, .LCPI0_35
.LPC0_34:
	add	r2, pc, r2
	moveq	r2, r4
	tst	r0, #2
	ldr	r0, .LCPI0_36
.LPC0_35:
	add	r1, pc, r1
	moveq	r3, r4
.LPC0_36:
	add	r0, pc, r0
	bl	printf
	mov	r0, #31
	bl	feclearexcept
	mov	r0, #20
	bl	feraiseexcept
	mov	r0, #4194304
	bl	fesetround
	add	r7, sp, #56
	mov	r0, r7
	bl	feholdexcept
	mov	r0, #31
	bl	fetestexcept
	ldr	r11, .LCPI0_37
	tst	r0, #16
	mov	r1, r6
	mov	r3, r5
.LPC0_37:
	add	r11, pc, r11
	moveq	r1, r4
	tst	r0, #8
	str	r1, [sp, #8]
	mov	r2, r11
	moveq	r2, r4
	tst	r0, #4
	moveq	r3, r4
	str	r2, [sp, #4]
	str	r3, [sp]
	tst	r0, #1
	ldr	r2, .LCPI0_38
	mov	r3, r10
	ldr	r1, .LCPI0_39
.LPC0_38:
	add	r2, pc, r2
	moveq	r2, r4
	tst	r0, #2
	ldr	r0, .LCPI0_40
.LPC0_39:
	add	r1, pc, r1
	moveq	r3, r4
.LPC0_40:
	add	r0, pc, r0
	bl	printf
	mov	r0, #31
	bl	feclearexcept
	mov	r0, #2
	bl	feraiseexcept
	mov	r0, #8388608
	bl	fesetround
	mov	r0, r7
	bl	feupdateenv
	bl	fegetround
	ldr	r5, .LCPI0_41
	sub	r0, r0, #4194304
	clz	r0, r0
.LPC0_41:
	add	r5, pc, r5
	lsr	r1, r0, #5
	mov	r0, r5
	bl	printf
	mov	r0, #31
	bl	fetestexcept
	ldr	r3, .LCPI0_42
	tst	r0, #16
	moveq	r6, r4
	tst	r0, #8
	moveq	r11, r4
	tst	r0, #4
.LPC0_42:
	add	r3, pc, r3
	str	r6, [sp, #8]
	moveq	r3, r4
	tst	r0, #1
	stm	sp, {r3, r11}
	mov	r3, r10
	ldr	r11, .LCPI0_43
	ldr	r1, .LCPI0_44
.LPC0_43:
	add	r11, pc, r11
.LPC0_44:
	add	r1, pc, r1
	mov	r2, r11
	moveq	r2, r4
	tst	r0, #2
	ldr	r0, .LCPI0_45
	moveq	r3, r4
.LPC0_45:
	add	r0, pc, r0
	bl	printf
	mov	r0, #31
	bl	feclearexcept
	mov	r0, r7
	bl	fegetenv
	mvn	r0, #0
	bl	fesetenv
	bl	fegetround
	clz	r0, r0
	lsr	r1, r0, #5
	mov	r0, r5
	bl	printf
	mov	r0, r7
	bl	fesetenv
	bl	fegetround
	sub	r0, r0, #4194304
	clz	r0, r0
	lsr	r1, r0, #5
	mov	r0, r5
	bl	printf
	mov	r0, #31
	bl	fetestexcept
	ldr	r1, .LCPI0_46
	tst	r0, #16
	ldr	r2, .LCPI0_47
.LPC0_46:
	add	r1, pc, r1
	ldr	r3, .LCPI0_48
	moveq	r1, r4
	tst	r0, #8
.LPC0_47:
	add	r2, pc, r2
.LPC0_48:
	add	r3, pc, r3
	moveq	r2, r4
	tst	r0, #4
	moveq	r3, r4
	str	r2, [sp, #4]
	str	r3, [sp]
	tst	r0, #1
	str	r1, [sp, #8]
	mov	r2, r11
	ldr	r1, .LCPI0_49
	moveq	r2, r4
	tst	r0, #2
	ldr	r0, .LCPI0_50
	moveq	r10, r4
.LPC0_49:
	add	r1, pc, r1
.LPC0_50:
	add	r0, pc, r0
	mov	r3, r10
	bl	printf
	mov	r0, #31
	bl	feclearexcept
	movw	r9, #0
	movt	r9, #16368
	strd	r8, r9, [sp, #176]
	movw	r9, #0
	movt	r9, #16392
	strd	r8, r9, [sp, #168]
	mov	r9, r8
	mov	r0, r8
	strd	r8, r9, [sp, #160]
	bl	fesetround
	ldrd	r0, r1, [sp, #176]
	ldrd	r2, r3, [sp, #168]
	bl	__aeabi_ddiv
                                        @ kill: def $r0 killed $r0 killed $r0_r1 def $r0_r1
                                        @ kill: def $r1 killed $r1 killed $r0_r1 def $r0_r1
	strd	r0, r1, [sp, #144]
	ldrd	r0, r1, [sp, #176]
	ldrd	r2, r3, [sp, #176]
	bl	__aeabi_dsub
                                        @ kill: def $r0 killed $r0 killed $r0_r1 def $r0_r1
                                        @ kill: def $r1 killed $r1 killed $r0_r1 def $r0_r1
	strd	r0, r1, [sp, #152]
	ldrd	r0, r1, [sp, #152]
	ldr	r5, .LCPI0_51
	lsr	r1, r1, #31
.LPC0_51:
	add	r5, pc, r5
	mov	r0, r5
	bl	printf
	mov	r0, #8388608
	bl	fesetround
	ldrd	r0, r1, [sp, #176]
	ldrd	r2, r3, [sp, #168]
	bl	__aeabi_ddiv
                                        @ kill: def $r0 killed $r0 killed $r0_r1 def $r0_r1
                                        @ kill: def $r1 killed $r1 killed $r0_r1 def $r0_r1
	strd	r0, r1, [sp, #136]
	ldrd	r0, r1, [sp, #176]
	ldrd	r2, r3, [sp, #176]
	bl	__aeabi_dsub
                                        @ kill: def $r0 killed $r0 killed $r0_r1 def $r0_r1
                                        @ kill: def $r1 killed $r1 killed $r0_r1 def $r0_r1
	strd	r0, r1, [sp, #152]
	ldrd	r0, r1, [sp, #152]
	lsr	r1, r1, #31
	mov	r0, r5
	bl	printf
	mov	r0, #4194304
	bl	fesetround
	ldrd	r0, r1, [sp, #176]
	ldrd	r2, r3, [sp, #168]
	bl	__aeabi_ddiv
                                        @ kill: def $r0 killed $r0 killed $r0_r1 def $r0_r1
                                        @ kill: def $r1 killed $r1 killed $r0_r1 def $r0_r1
	strd	r0, r1, [sp, #128]
	ldrd	r0, r1, [sp, #176]
	ldrd	r2, r3, [sp, #176]
	bl	__aeabi_dsub
                                        @ kill: def $r0 killed $r0 killed $r0_r1 def $r0_r1
                                        @ kill: def $r1 killed $r1 killed $r0_r1 def $r0_r1
	strd	r0, r1, [sp, #152]
	ldrd	r0, r1, [sp, #152]
	lsr	r1, r1, #31
	mov	r0, r5
	bl	printf
	mov	r0, #12582912
	bl	fesetround
	ldrd	r0, r1, [sp, #176]
	ldrd	r2, r3, [sp, #168]
	bl	__aeabi_ddiv
                                        @ kill: def $r0 killed $r0 killed $r0_r1 def $r0_r1
                                        @ kill: def $r1 killed $r1 killed $r0_r1 def $r0_r1
	strd	r0, r1, [sp, #120]
	ldrd	r0, r1, [sp, #176]
	ldrd	r2, r3, [sp, #176]
	bl	__aeabi_dsub
                                        @ kill: def $r0 killed $r0 killed $r0_r1 def $r0_r1
                                        @ kill: def $r1 killed $r1 killed $r0_r1 def $r0_r1
	strd	r0, r1, [sp, #152]
	ldrd	r0, r1, [sp, #152]
	lsr	r1, r1, #31
	mov	r0, r5
	bl	printf
	mov	r0, r8
	bl	fesetround
	ldrd	r10, r11, [sp, #136]
	ldrd	r0, r1, [sp, #128]
	strd	r0, r1, [sp, #32]               @ 8-byte Spill
	ldrd	r8, r9, [sp, #120]
	ldrd	r6, r7, [sp, #136]
	ldrd	r0, r1, [sp, #144]
	ldrd	r2, r3, [sp, #136]
	bl	__aeabi_dcmpeq
	mov	r5, #1
	cmp	r0, #0
	bne	.LBB0_6
@ %bb.5:
	ldrd	r0, r1, [sp, #144]
	ldrd	r2, r3, [sp, #128]
	bl	__aeabi_dcmpeq
	mov	r5, r0
	cmp	r0, #0
	movwne	r5, #1
.LBB0_6:
	mov	r0, r8
	mov	r1, r9
	mov	r2, r6
	mov	r3, r7
	bl	__aeabi_dcmpeq
	ldrd	r2, r3, [sp, #32]               @ 8-byte Reload
	mov	r6, r0
	mov	r0, r10
	mov	r1, r11
	bl	__aeabi_dcmplt
	mov	r1, r0
	cmp	r0, #0
	ldr	r0, .LCPI0_52
	movwne	r1, #1
	cmp	r6, #0
	mov	r3, r5
	movwne	r6, #1
.LPC0_52:
	add	r0, pc, r0
	mov	r2, r6
	bl	printf
	mov	r0, #31
	bl	fetestexcept
	ldr	r9, .LCPI0_53
	tst	r0, #16
	ldr	r4, .LCPI0_54
	ldr	r7, .LCPI0_55
.LPC0_53:
	add	r9, pc, r9
	ldr	r5, .LCPI0_56
.LPC0_54:
	add	r4, pc, r4
.LPC0_55:
	add	r7, pc, r7
	mov	r1, r9
.LPC0_56:
	add	r5, pc, r5
	moveq	r1, r4
	tst	r0, #8
	mov	r2, r7
	moveq	r2, r4
	tst	r0, #4
	mov	r3, r5
	str	r2, [sp, #4]
	moveq	r3, r4
	str	r1, [sp, #8]
	str	r3, [sp]
	tst	r0, #1
	ldr	r10, .LCPI0_57
	ldr	r6, .LCPI0_58
	ldr	r8, .LCPI0_59
.LPC0_57:
	add	r10, pc, r10
	ldr	r1, .LCPI0_60
.LPC0_58:
	add	r6, pc, r6
	mov	r2, r10
.LPC0_59:
	add	r8, pc, r8
	moveq	r2, r4
	tst	r0, #2
	mov	r3, r6
.LPC0_60:
	add	r1, pc, r1
	moveq	r3, r4
	mov	r0, r8
	bl	printf
	mov	r0, #31
	bl	feclearexcept
	ldrd	r0, r1, [sp, #176]
	ldrd	r2, r3, [sp, #160]
	bl	__aeabi_ddiv
                                        @ kill: def $r0 killed $r0 killed $r0_r1 def $r0_r1
                                        @ kill: def $r1 killed $r1 killed $r0_r1 def $r0_r1
	strd	r0, r1, [sp, #152]
	mov	r0, #31
	bl	fetestexcept
	tst	r0, #16
	mov	r1, r9
	moveq	r1, r4
	tst	r0, #8
	mov	r2, r7
	mov	r3, r5
	moveq	r2, r4
	tst	r0, #4
	moveq	r3, r4
	str	r2, [sp, #4]
	str	r3, [sp]
	tst	r0, #1
	str	r1, [sp, #8]
	mov	r2, r10
	ldr	r1, .LCPI0_61
	moveq	r2, r4
	tst	r0, #2
	mov	r3, r6
.LPC0_61:
	add	r1, pc, r1
	moveq	r3, r4
	mov	r0, r8
	bl	printf
	mov	r0, #31
	bl	feclearexcept
	ldrd	r0, r1, [sp, #160]
	ldrd	r2, r3, [sp, #160]
	bl	__aeabi_ddiv
                                        @ kill: def $r0 killed $r0 killed $r0_r1 def $r0_r1
                                        @ kill: def $r1 killed $r1 killed $r0_r1 def $r0_r1
	strd	r0, r1, [sp, #152]
	mov	r0, #31
	bl	fetestexcept
	tst	r0, #16
	mov	r1, r9
	moveq	r1, r4
	tst	r0, #8
	mov	r2, r7
	mov	r3, r5
	moveq	r2, r4
	tst	r0, #4
	moveq	r3, r4
	str	r2, [sp, #4]
	str	r3, [sp]
	tst	r0, #1
	str	r1, [sp, #8]
	mov	r2, r10
	ldr	r1, .LCPI0_62
	moveq	r2, r4
	tst	r0, #2
	mov	r3, r6
.LPC0_62:
	add	r1, pc, r1
	moveq	r3, r4
	mov	r0, r8
	bl	printf
	mov	r0, #31
	bl	feclearexcept
	ldrd	r0, r1, [sp, #176]
	ldrd	r2, r3, [sp, #168]
	bl	__aeabi_dadd
                                        @ kill: def $r0 killed $r0 killed $r0_r1 def $r0_r1
                                        @ kill: def $r1 killed $r1 killed $r0_r1 def $r0_r1
	strd	r0, r1, [sp, #152]
	mov	r0, #31
	bl	fetestexcept
	tst	r0, #16
	moveq	r9, r4
	tst	r0, #8
	moveq	r7, r4
	tst	r0, #4
	moveq	r5, r4
	tst	r0, #1
	stm	sp, {r5, r7, r9}
	moveq	r10, r4
	tst	r0, #2
	ldr	r1, .LCPI0_63
	moveq	r6, r4
	mov	r0, r8
	mov	r2, r10
.LPC0_63:
	add	r1, pc, r1
	mov	r3, r6
	bl	printf
	mov	r0, #31
	bl	feclearexcept
	mov	r0, #0
	add	sp, sp, #188
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.7:
.LCPI0_0:
	.long	main.in-(.LPC0_0+8)
.LCPI0_1:
	.long	.L.str.17-(.LPC0_1+8)
.LCPI0_2:
	.long	modes-(.LPC0_2+8)
.LCPI0_3:
	.long	names-(.LPC0_3+8)
.LCPI0_4:
	.long	.L.str.15-(.LPC0_4+8)
.LCPI0_5:
	.long	.L.str.16-(.LPC0_5+8)
.LCPI0_6:
	.long	.L.str.18-(.LPC0_6+8)
.LCPI0_7:
	.long	.L.str.2-(.LPC0_7+8)
.LCPI0_8:
	.long	.L.str.40-(.LPC0_8+8)
.LCPI0_9:
	.long	.L.str.23-(.LPC0_9+8)
.LCPI0_10:
	.long	.L.str.39-(.LPC0_10+8)
.LCPI0_11:
	.long	.L.str.38-(.LPC0_11+8)
.LCPI0_12:
	.long	.L.str.36-(.LPC0_12+8)
.LCPI0_13:
	.long	.L.str.37-(.LPC0_13+8)
.LCPI0_14:
	.long	.L.str.35-(.LPC0_14+8)
.LCPI0_15:
	.long	.L.str-(.LPC0_15+8)
.LCPI0_16:
	.long	.L.str.40-(.LPC0_16+8)
.LCPI0_17:
	.long	.L.str.35-(.LPC0_17+8)
.LCPI0_18:
	.long	.L.str.19-(.LPC0_18+8)
.LCPI0_19:
	.long	.L.str.35-(.LPC0_19+8)
.LCPI0_20:
	.long	.L.str.20-(.LPC0_20+8)
.LCPI0_21:
	.long	.L.str.35-(.LPC0_21+8)
.LCPI0_22:
	.long	.L.str.17-(.LPC0_22+8)
.LCPI0_23:
	.long	.L.str.21-(.LPC0_23+8)
.LCPI0_24:
	.long	.L.str.23-(.LPC0_24+8)
.LCPI0_25:
	.long	.L.str.24-(.LPC0_25+8)
.LCPI0_26:
	.long	.L.str.25-(.LPC0_26+8)
.LCPI0_27:
	.long	.L.str.22-(.LPC0_27+8)
.LCPI0_28:
	.long	.L.str.40-(.LPC0_28+8)
.LCPI0_29:
	.long	.L.str.39-(.LPC0_29+8)
.LCPI0_30:
	.long	.L.str.38-(.LPC0_30+8)
.LCPI0_31:
	.long	.L.str.36-(.LPC0_31+8)
.LCPI0_32:
	.long	.L.str.35-(.LPC0_32+8)
.LCPI0_33:
	.long	.L.str.26-(.LPC0_33+8)
.LCPI0_34:
	.long	.L.str.36-(.LPC0_34+8)
.LCPI0_35:
	.long	.L.str.27-(.LPC0_35+8)
.LCPI0_36:
	.long	.L.str.35-(.LPC0_36+8)
.LCPI0_37:
	.long	.L.str.39-(.LPC0_37+8)
.LCPI0_38:
	.long	.L.str.36-(.LPC0_38+8)
.LCPI0_39:
	.long	.L.str.28-(.LPC0_39+8)
.LCPI0_40:
	.long	.L.str.35-(.LPC0_40+8)
.LCPI0_41:
	.long	.L.str.21-(.LPC0_41+8)
.LCPI0_42:
	.long	.L.str.38-(.LPC0_42+8)
.LCPI0_43:
	.long	.L.str.36-(.LPC0_43+8)
.LCPI0_44:
	.long	.L.str.29-(.LPC0_44+8)
.LCPI0_45:
	.long	.L.str.35-(.LPC0_45+8)
.LCPI0_46:
	.long	.L.str.40-(.LPC0_46+8)
.LCPI0_47:
	.long	.L.str.39-(.LPC0_47+8)
.LCPI0_48:
	.long	.L.str.38-(.LPC0_48+8)
.LCPI0_49:
	.long	.L.str.30-(.LPC0_49+8)
.LCPI0_50:
	.long	.L.str.35-(.LPC0_50+8)
.LCPI0_51:
	.long	.L.str.41-(.LPC0_51+8)
.LCPI0_52:
	.long	.L.str.42-(.LPC0_52+8)
.LCPI0_53:
	.long	.L.str.40-(.LPC0_53+8)
.LCPI0_54:
	.long	.L.str.23-(.LPC0_54+8)
.LCPI0_55:
	.long	.L.str.39-(.LPC0_55+8)
.LCPI0_56:
	.long	.L.str.38-(.LPC0_56+8)
.LCPI0_57:
	.long	.L.str.36-(.LPC0_57+8)
.LCPI0_58:
	.long	.L.str.37-(.LPC0_58+8)
.LCPI0_59:
	.long	.L.str.35-(.LPC0_59+8)
.LCPI0_60:
	.long	.L.str.43-(.LPC0_60+8)
.LCPI0_61:
	.long	.L.str.44-(.LPC0_61+8)
.LCPI0_62:
	.long	.L.str.45-(.LPC0_62+8)
.LCPI0_63:
	.long	.L.str.46-(.LPC0_63+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.type	main.in,%object                 @ @main.in
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
main.in:
	.long	.L.str
	.long	.L.str.1
	.long	.L.str.2
	.long	.L.str.3
	.long	.L.str.4
	.long	.L.str.5
	.long	.L.str.6
	.long	.L.str.7
	.long	.L.str.8
	.long	.L.str.9
	.long	.L.str.10
	.long	.L.str.11
	.long	.L.str.12
	.long	.L.str.13
	.long	.L.str.14
	.size	main.in, 60

	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"0.1"
	.size	.L.str, 4

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"-0.1"
	.size	.L.str.1, 5

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"0.5"
	.size	.L.str.2, 4

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"1e400"
	.size	.L.str.3, 6

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"-1e400"
	.size	.L.str.4, 7

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"1e-400"
	.size	.L.str.5, 7

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"-1e-400"
	.size	.L.str.6, 8

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"1e-310"
	.size	.L.str.7, 7

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"3.5e38"
	.size	.L.str.8, 7

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"16777217"
	.size	.L.str.9, 9

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"9007199254740993"
	.size	.L.str.10, 17

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	"nan(123)"
	.size	.L.str.11, 9

	.type	.L.str.12,%object               @ @.str.12
.L.str.12:
	.asciz	"-nan(0x7ffff)"
	.size	.L.str.12, 14

	.type	.L.str.13,%object               @ @.str.13
.L.str.13:
	.asciz	"nan(077)"
	.size	.L.str.13, 9

	.type	.L.str.14,%object               @ @.str.14
.L.str.14:
	.asciz	"nan(12z)"
	.size	.L.str.14, 9

	.type	.L.str.15,%object               @ @.str.15
.L.str.15:
	.asciz	"%s %d"
	.size	.L.str.15, 6

	.type	names,%object                   @ @names
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
names:
	.long	.L.str.31
	.long	.L.str.32
	.long	.L.str.33
	.long	.L.str.34
	.size	names, 16

	.type	modes,%object                   @ @modes
	.section	.rodata.cst16,"aM",%progbits,16
	.p2align	2, 0x0
modes:
	.long	0                               @ 0x0
	.long	8388608                         @ 0x800000
	.long	4194304                         @ 0x400000
	.long	12582912                        @ 0xc00000
	.size	modes, 16

	.type	.L.str.16,%object               @ @.str.16
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.16:
	.asciz	" %d\n"
	.size	.L.str.16, 5

	.type	.L.str.17,%object               @ @.str.17
.L.str.17:
	.asciz	"%s %016llx %08x\n"
	.size	.L.str.17, 17

	.type	.L.str.18,%object               @ @.str.18
.L.str.18:
	.asciz	"%.2f %.0f %.1e %.3g %.0a\n"
	.size	.L.str.18, 26

	.type	.L.str.19,%object               @ @.str.19
.L.str.19:
	.asciz	"1e999"
	.size	.L.str.19, 6

	.type	.L.str.20,%object               @ @.str.20
.L.str.20:
	.asciz	"1e-999"
	.size	.L.str.20, 7

	.type	.L.str.21,%object               @ @.str.21
.L.str.21:
	.asciz	"%d\n"
	.size	.L.str.21, 4

	.type	.L.str.22,%object               @ @.str.22
.L.str.22:
	.asciz	"%016llx %016llx %08x\n"
	.size	.L.str.22, 22

	.type	.L.str.23,%object               @ @.str.23
.L.str.23:
	.zero	1
	.size	.L.str.23, 1

	.type	.L.str.24,%object               @ @.str.24
.L.str.24:
	.asciz	"0x55"
	.size	.L.str.24, 5

	.type	.L.str.25,%object               @ @.str.25
.L.str.25:
	.asciz	"9"
	.size	.L.str.25, 2

	.type	.L.str.26,%object               @ @.str.26
.L.str.26:
	.asciz	"raised"
	.size	.L.str.26, 7

	.type	.L.str.27,%object               @ @.str.27
.L.str.27:
	.asciz	"set"
	.size	.L.str.27, 4

	.type	.L.str.28,%object               @ @.str.28
.L.str.28:
	.asciz	"held"
	.size	.L.str.28, 5

	.type	.L.str.29,%object               @ @.str.29
.L.str.29:
	.asciz	"updated"
	.size	.L.str.29, 8

	.type	.L.str.30,%object               @ @.str.30
.L.str.30:
	.asciz	"done"
	.size	.L.str.30, 5

	.type	.L.str.31,%object               @ @.str.31
.L.str.31:
	.asciz	"nearest"
	.size	.L.str.31, 8

	.type	.L.str.32,%object               @ @.str.32
.L.str.32:
	.asciz	"down"
	.size	.L.str.32, 5

	.type	.L.str.33,%object               @ @.str.33
.L.str.33:
	.asciz	"up"
	.size	.L.str.33, 3

	.type	.L.str.34,%object               @ @.str.34
.L.str.34:
	.asciz	"zero"
	.size	.L.str.34, 5

	.type	.L.str.35,%object               @ @.str.35
.L.str.35:
	.asciz	"%s:%s%s%s%s%s\n"
	.size	.L.str.35, 15

	.type	.L.str.36,%object               @ @.str.36
.L.str.36:
	.asciz	" invalid"
	.size	.L.str.36, 9

	.type	.L.str.37,%object               @ @.str.37
.L.str.37:
	.asciz	" by zero"
	.size	.L.str.37, 9

	.type	.L.str.38,%object               @ @.str.38
.L.str.38:
	.asciz	" overflow"
	.size	.L.str.38, 10

	.type	.L.str.39,%object               @ @.str.39
.L.str.39:
	.asciz	" underflow"
	.size	.L.str.39, 11

	.type	.L.str.40,%object               @ @.str.40
.L.str.40:
	.asciz	" inexact"
	.size	.L.str.40, 9

	.type	.L.str.41,%object               @ @.str.41
.L.str.41:
	.asciz	"%d"
	.size	.L.str.41, 3

	.type	.L.str.42,%object               @ @.str.42
.L.str.42:
	.asciz	" %d %d %d\n"
	.size	.L.str.42, 11

	.type	.L.str.43,%object               @ @.str.43
.L.str.43:
	.asciz	"a third"
	.size	.L.str.43, 8

	.type	.L.str.44,%object               @ @.str.44
.L.str.44:
	.asciz	"over 0"
	.size	.L.str.44, 7

	.type	.L.str.45,%object               @ @.str.45
.L.str.45:
	.asciz	"0 / 0"
	.size	.L.str.45, 6

	.type	.L.str.46,%object               @ @.str.46
.L.str.46:
	.asciz	"exact"
	.size	.L.str.46, 6

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals
