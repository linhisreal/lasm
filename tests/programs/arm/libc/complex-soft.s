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
	.file	"complex.c"
	.globl	show                            @ -- Begin function show
	.p2align	2
	.type	show,%function
	.code	32                              @ @show
show:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#28
	sub	sp, sp, #28
	mov	r9, r1
	mov	r8, r0
	mov	r0, r2
	mov	r1, r3
	mov	r6, r3
	mov	r7, r2
	bl	__aeabi_dcmpun
	ldr	r11, [sp, #68]
	mov	r5, r0
	ldr	r4, [sp, #64]
	mov	r1, r11
	mov	r3, r11
	mov	r0, r4
	mov	r2, r4
	bl	__aeabi_dcmpun
	cmp	r0, #0
	mov	r10, r4
	movwne	r10, #0
	mov	r1, r7
	moveq	r10, r4
	cmp	r5, #0
	movwne	r1, #0
	str	r9, [sp, #8]
	moveq	r1, r7
	cmp	r0, #0
	mov	r0, r11
	str	r1, [sp]
	movwne	r0, #0
	mov	r1, r8
	movtne	r0, #32760
	bicne	r11, r0, #-2147483648
	cmp	r5, #0
	mov	r0, r6
	movwne	r0, #0
	strd	r10, r11, [sp, #16]
	movtne	r0, #32760
	bicne	r6, r0, #-2147483648
	str	r6, [sp, #4]
	mov	r2, r9
	ldr	r0, .LCPI0_0
.LPC0_0:
	add	r0, pc, r0
	bl	printf
	add	sp, sp, #28
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.1:
.LCPI0_0:
	.long	.L.str.17-(.LPC0_0+8)
.Lfunc_end0:
	.size	show, .Lfunc_end0-show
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
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#436
	sub	sp, sp, #436
	movw	r0, #0
	movw	r1, #59160
	movt	r0, #16352
	movt	r1, #59764
	str	r0, [sp, #196]
	movw	r0, #0
	movt	r0, #16336
	movw	r2, #0
	str	r0, [sp, #204]
	movw	r0, #0
	movt	r0, #49144
	str	r1, [sp, #364]
	str	r0, [sp, #212]
	mov	r0, #1073741824
	str	r0, [sp, #220]
	movw	r0, #0
	movt	r0, #16392
	movw	r1, #0
	str	r0, [sp, #228]
	movw	r0, #0
	movt	r0, #49168
	mov	r3, #0
	str	r0, [sp, #236]
	movw	r0, #13107
	movt	r0, #49123
	movt	r2, #16368
	str	r0, [sp, #244]
	movw	r0, #13107
	movt	r0, #13107
	movt	r1, #65520
	str	r0, [sp, #240]
	movw	r0, #39321
	movt	r0, #49129
	str	r3, [sp, #192]
	str	r0, [sp, #252]
	movw	r0, #32463
	movt	r0, #53065
	str	r3, [sp, #200]
	str	r0, [sp, #248]
	movw	r0, #11787
	movt	r0, #15889
	str	r3, [sp, #208]
	str	r0, [sp, #260]
	movw	r0, #54933
	movt	r0, #59430
	str	r3, [sp, #216]
	str	r0, [sp, #256]
	movw	r0, #12288
	movt	r0, #16518
	str	r3, [sp, #224]
	str	r0, [sp, #276]
	mov	r0, #-1073741824
	str	r0, [sp, #292]
	add	r6, sp, #176
	str	r0, [sp, #308]
	mov	r0, #-2147483648
	str	r0, [sp, #316]
	add	r4, r6, #8
	str	r0, [sp, #332]
	movw	r0, #59160
	movt	r0, #26996
	str	r3, [sp, #232]
	str	r0, [sp, #356]
	movw	r0, #25178
	movt	r0, #55255
	str	r2, [sp, #268]
	str	r0, [sp, #352]
	str	r0, [sp, #360]
	movw	r0, #0
	movt	r0, #32752
	str	r3, [sp, #264]
	str	r0, [sp, #372]
	str	r0, [sp, #396]
	movw	r0, #0
	movt	r0, #32760
	str	r3, [sp, #272]
	str	r0, [sp, #412]
	str	r0, [sp, #420]
	add	r0, sp, #152
	add	r0, r0, #8
	str	r0, [sp, #52]                   @ 4-byte Spill
	add	r0, sp, #168
	str	r2, [sp, #284]
	add	r0, r0, #4
	str	r3, [sp, #280]
	str	r3, [sp, #288]
	str	r3, [sp, #300]
	str	r3, [sp, #296]
	str	r3, [sp, #304]
	str	r3, [sp, #312]
	str	r3, [sp, #324]
	str	r3, [sp, #320]
	str	r3, [sp, #328]
	str	r2, [sp, #340]
	str	r3, [sp, #336]
	str	r3, [sp, #348]
	str	r3, [sp, #344]
	str	r3, [sp, #368]
	str	r2, [sp, #380]
	str	r3, [sp, #376]
	str	r1, [sp, #388]
	str	r3, [sp, #384]
	str	r3, [sp, #392]
	str	r3, [sp, #404]
	str	r3, [sp, #400]
	str	r3, [sp, #408]
	str	r3, [sp, #416]
	str	r3, [sp, #428]
	str	r3, [sp, #424]
	str	r0, [sp, #48]                   @ 4-byte Spill
	ldr	r5, .LCPI1_0
	ldr	r7, .LCPI1_1
.LPC1_0:
	add	r5, pc, r5
	str	r4, [sp, #44]                   @ 4-byte Spill
.LPC1_1:
	add	r7, pc, r7
.LBB1_1:                                @ =>This Loop Header: Depth=1
                                        @     Child Loop BB1_4 Depth 2
	add	r0, sp, #192
	str	r3, [sp, #40]                   @ 4-byte Spill
	ldr	r8, [r0, r3, lsl #4]
	add	r0, r0, r3, lsl #4
	ldmib	r0, {r9, r10, r11}
	mov	r0, r8
	mov	r2, r8
	mov	r1, r9
	mov	r3, r9
	bl	__aeabi_dcmpun
	str	r0, [sp, #60]                   @ 4-byte Spill
	mov	r0, r10
	mov	r1, r11
	mov	r2, r10
	mov	r3, r11
	bl	__aeabi_dcmpun
	mov	r1, r0
	mov	r0, #6
	str	r0, [sp, #8]
	cmp	r1, #0
	mov	r0, r10
	ldr	r2, [sp, #60]                   @ 4-byte Reload
	movwne	r0, #0
	mov	r3, r1
	moveq	r0, r10
	str	r1, [sp, #32]                   @ 4-byte Spill
	cmp	r2, #0
	mov	r1, r8
	movwne	r1, #0
	str	r0, [sp, #16]
	moveq	r1, r8
	cmp	r3, #0
	str	r1, [sp]
	mov	r1, r11
	movwne	r1, #0
	mov	r3, r11
	movtne	r1, #32760
	bicne	r3, r1, #-2147483648
	cmp	r2, #0
	mov	r0, r9
	movwne	r0, #0
	mov	r1, r9
	movtne	r0, #32760
	bicne	r1, r0, #-2147483648
	str	r1, [sp, #4]
	mov	r0, r5
	mov	r1, r7
	mov	r2, #6
	str	r3, [sp, #20]
	bl	printf
	mov	r0, r8
	mov	r1, r9
	mov	r2, r10
	mov	r3, r11
	bl	cabs
	str	r0, [sp, #56]                   @ 4-byte Spill
	mov	r0, r8
	str	r1, [sp, #36]                   @ 4-byte Spill
	mov	r1, r9
	mov	r2, r10
	mov	r3, r11
	bl	carg
	mov	r5, r0
	mov	r7, r1
	mov	r0, r8
	mov	r1, r9
	mov	r2, r10
	mov	r3, r11
	str	r8, [sp, #76]                   @ 4-byte Spill
	str	r9, [sp, #72]                   @ 4-byte Spill
	str	r10, [sp, #68]                  @ 4-byte Spill
	str	r11, [sp, #64]                  @ 4-byte Spill
	bl	carg
	mov	r2, r0
	mov	r3, r1
	mov	r0, r5
	mov	r1, r7
	ldr	r5, [sp, #60]                   @ 4-byte Reload
	ldr	r7, [sp, #32]                   @ 4-byte Reload
	bl	__aeabi_dcmpeq
	cmp	r5, #0
	mov	r1, #0
	movwne	r5, #1
	cmp	r7, #0
	movwne	r7, #1
	cmp	r0, #0
	mov	r0, #0
	beq	.LBB1_3
@ %bb.2:                                @   in Loop: Header=BB1_1 Depth=1
	ldr	r0, [sp, #76]                   @ 4-byte Reload
	ldr	r1, [sp, #72]                   @ 4-byte Reload
	ldr	r2, [sp, #68]                   @ 4-byte Reload
	ldr	r3, [sp, #64]                   @ 4-byte Reload
	bl	carg
.LBB1_3:                                @   in Loop: Header=BB1_1 Depth=1
	ldr	r10, [sp, #68]                  @ 4-byte Reload
	cmp	r7, #0
	ldr	r8, [sp, #76]                   @ 4-byte Reload
	ldr	r11, [sp, #64]                  @ 4-byte Reload
	mov	r2, r10
	ldr	r9, [sp, #72]                   @ 4-byte Reload
	movwne	r2, #0
	cmp	r5, #0
	mov	r3, r8
	str	r2, [sp, #16]
	movwne	r3, #0
	cmp	r7, #0
	mov	r7, r11
	movwne	r7, #0
	cmp	r5, #0
	mov	r5, r9
	str	r7, [sp, #20]
	movwne	r5, #0
	stm	sp, {r0, r1, r3, r5}
	ldr	r0, .LCPI1_2
	ldr	r2, [sp, #56]                   @ 4-byte Reload
	ldr	r3, [sp, #36]                   @ 4-byte Reload
.LPC1_2:
	add	r0, pc, r0
	bl	printf
	mov	r0, r8
	mov	r1, r9
	bl	__aeabi_d2f
	str	r0, [sp, #60]                   @ 4-byte Spill
	mov	r0, r10
	mov	r1, r11
	bl	__aeabi_d2f
	mov	r10, #0
	str	r0, [sp, #56]                   @ 4-byte Spill
.LBB1_4:                                @   Parent Loop BB1_1 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldr	r8, .LCPI1_3
	ldr	r0, [sp, #68]                   @ 4-byte Reload
.LPC1_3:
	add	r8, pc, r8
	ldr	r2, [sp, #64]                   @ 4-byte Reload
	stm	sp, {r0, r2}
	mov	r0, r6
	ldr	r7, [r8, r10]!
	ldr	r2, [sp, #76]                   @ 4-byte Reload
	ldr	r1, [r8, #4]
	ldr	r3, [sp, #72]                   @ 4-byte Reload
	blx	r1
	ldr	r5, [sp, #176]
	ldr	r11, [sp, #180]
	mov	r0, r5
	mov	r2, r5
	mov	r1, r11
	mov	r3, r11
	bl	__aeabi_dcmpun
	mov	r4, r0
	ldr	r0, [sp, #44]                   @ 4-byte Reload
	ldm	r0, {r6, r9}
	mov	r1, r9
	mov	r3, r9
	mov	r0, r6
	mov	r2, r6
	bl	__aeabi_dcmpun
	cmp	r0, #0
	mov	r2, r6
	movwne	r2, #0
	mov	r1, #12
	moveq	r2, r6
	str	r1, [sp, #8]
	cmp	r4, #0
	mov	r1, r5
	movwne	r1, #0
	str	r2, [sp, #16]
	moveq	r1, r5
	cmp	r0, #0
	mov	r0, r9
	str	r1, [sp]
	movwne	r0, #0
	mov	r1, r7
	movtne	r0, #32760
	bicne	r9, r0, #-2147483648
	cmp	r4, #0
	mov	r0, r11
	movwne	r0, #0
	str	r9, [sp, #20]
	movtne	r0, #32760
	bicne	r11, r0, #-2147483648
	str	r11, [sp, #4]
	mov	r2, #12
	ldr	r0, .LCPI1_4
.LPC1_4:
	add	r0, pc, r0
	bl	printf
	ldr	r3, [r8, #8]
	add	r0, sp, #168
	ldr	r1, [sp, #60]                   @ 4-byte Reload
	ldr	r2, [sp, #56]                   @ 4-byte Reload
	blx	r3
	ldr	r4, [sp, #168]
	mov	r0, r4
	bl	__aeabi_f2d
	mov	r11, r0
	ldr	r0, [sp, #48]                   @ 4-byte Reload
	mov	r7, r1
	ldr	r6, [r0]
	mov	r0, r6
	bl	__aeabi_f2d
	mov	r9, r0
	mov	r5, r1
	mov	r0, r4
	mov	r1, r4
	bl	__aeabi_fcmpun
	mov	r4, r0
	mov	r0, r6
	mov	r1, r6
	bl	__aeabi_fcmpun
	cmp	r0, #0
	mov	r2, r9
	movwne	r2, #0
	mov	r1, #5
	moveq	r2, r9
	str	r1, [sp, #8]
	cmp	r4, #0
	mov	r1, r11
	movwne	r1, #0
	str	r2, [sp, #16]
	moveq	r1, r11
	cmp	r0, #0
	mov	r0, r5
	str	r1, [sp]
	movwne	r0, #0
	mov	r2, #5
	movtne	r0, #32760
	bicne	r5, r0, #-2147483648
	cmp	r4, #0
	mov	r0, r7
	movwne	r0, #0
	str	r5, [sp, #20]
	movtne	r0, #32760
	bicne	r7, r0, #-2147483648
	str	r7, [sp, #4]
	ldr	r0, .LCPI1_5
	ldr	r11, .LCPI1_6
.LPC1_5:
	add	r0, pc, r0
.LPC1_6:
	add	r11, pc, r11
	mov	r1, r11
	bl	printf
	ldr	r0, [sp, #68]                   @ 4-byte Reload
	ldr	r2, [sp, #64]                   @ 4-byte Reload
	stm	sp, {r0, r2}
	add	r0, sp, #152
	ldr	r1, [r8, #12]
	ldr	r2, [sp, #76]                   @ 4-byte Reload
	ldr	r3, [sp, #72]                   @ 4-byte Reload
	blx	r1
	ldr	r4, [sp, #152]
	ldr	r7, [sp, #156]
	mov	r0, r4
	mov	r2, r4
	mov	r1, r7
	mov	r3, r7
	bl	__aeabi_dcmpun
	mov	r5, r0
	ldr	r0, [sp, #52]                   @ 4-byte Reload
	ldm	r0, {r6, r9}
	mov	r1, r9
	mov	r3, r9
	mov	r0, r6
	mov	r2, r6
	bl	__aeabi_dcmpun
	cmp	r0, #0
	mov	r8, r6
	movwne	r8, #0
	mov	r1, #12
	moveq	r8, r6
	str	r1, [sp, #8]
	cmp	r5, #0
	mov	r1, r4
	movwne	r1, #0
	mov	r2, #12
	moveq	r1, r4
	cmp	r0, #0
	mov	r0, r9
	str	r1, [sp]
	movwne	r0, #0
	mov	r1, r11
	movtne	r0, #32760
	bicne	r9, r0, #-2147483648
	cmp	r5, #0
	mov	r0, r7
	movwne	r0, #0
	strd	r8, r9, [sp, #16]
	movtne	r0, #32760
	bicne	r7, r0, #-2147483648
	str	r7, [sp, #4]
	add	r6, sp, #176
	ldr	r0, .LCPI1_7
.LPC1_7:
	add	r0, pc, r0
	bl	printf
	mov	r0, #10
	bl	putchar
	add	r10, r10, #16
	cmp	r10, #272
	bne	.LBB1_4
@ %bb.5:                                @   in Loop: Header=BB1_1 Depth=1
	ldr	r3, [sp, #40]                   @ 4-byte Reload
	ldr	r5, .LCPI1_8
	ldr	r7, .LCPI1_9
	add	r3, r3, #1
.LPC1_8:
	add	r5, pc, r5
	cmp	r3, #15
.LPC1_9:
	add	r7, pc, r7
	bne	.LBB1_1
@ %bb.6:
	movw	r0, #0
	movw	r1, #0
	movt	r0, #49120
	movw	r3, #0
	str	r0, [sp, #12]
	movw	r0, #0
	movt	r0, #16368
	mov	r10, #0
	str	r0, [sp, #20]
	add	r0, sp, #136
	movt	r1, #16388
	movt	r3, #16376
	mov	r2, #0
	str	r10, [sp]
	stmib	sp, {r1, r10}
	str	r10, [sp, #16]
	bl	cpow
	add	r11, sp, #136
	ldm	r11, {r4, r5, r7, r11}
	mov	r1, r5
	mov	r3, r5
	mov	r0, r4
	mov	r2, r4
	bl	__aeabi_dcmpun
	mov	r6, r0
	mov	r0, r7
	mov	r1, r11
	mov	r2, r7
	mov	r3, r11
	bl	__aeabi_dcmpun
	cmp	r0, #0
	mov	r2, r7
	movwne	r2, #0
	mov	r1, #11
	moveq	r2, r7
	str	r1, [sp, #8]
	cmp	r6, #0
	mov	r1, r4
	movwne	r1, #0
	str	r2, [sp, #16]
	moveq	r1, r4
	cmp	r0, #0
	mov	r0, r11
	str	r1, [sp]
	movwne	r0, #0
	mov	r2, #11
	movtne	r0, #32760
	bicne	r11, r0, #-2147483648
	cmp	r6, #0
	mov	r0, r5
	movwne	r0, #0
	str	r11, [sp, #20]
	movtne	r0, #32760
	bicne	r5, r0, #-2147483648
	str	r5, [sp, #4]
	ldr	r8, .LCPI1_10
	ldr	r1, .LCPI1_11
.LPC1_10:
	add	r8, pc, r8
.LPC1_11:
	add	r1, pc, r1
	mov	r0, r8
	bl	printf
	mov	r0, #1065353216
	movw	r2, #0
	str	r0, [sp]
	add	r0, sp, #128
	movt	r2, #16416
	mov	r1, #1069547520
	mov	r3, #-1090519040
	bl	cpowf
	ldr	r6, [sp, #128]
	ldr	r7, [sp, #132]
	mov	r0, r6
	bl	__aeabi_f2d
	mov	r11, r0
	mov	r0, r7
	mov	r5, r1
	bl	__aeabi_f2d
	mov	r4, r0
	mov	r9, r1
	mov	r0, r6
	mov	r1, r6
	bl	__aeabi_fcmpun
	mov	r6, r0
	mov	r0, r7
	mov	r1, r7
	bl	__aeabi_fcmpun
	cmp	r0, #0
	mov	r2, r4
	movwne	r2, #0
	mov	r1, #5
	moveq	r2, r4
	str	r1, [sp, #8]
	cmp	r6, #0
	mov	r1, r11
	movwne	r1, #0
	str	r2, [sp, #16]
	moveq	r1, r11
	cmp	r0, #0
	mov	r0, r9
	str	r1, [sp]
	movwne	r0, #0
	mov	r2, #5
	movtne	r0, #32760
	bicne	r9, r0, #-2147483648
	cmp	r6, #0
	mov	r0, r5
	movwne	r0, #0
	str	r9, [sp, #20]
	movtne	r0, #32760
	bicne	r5, r0, #-2147483648
	str	r5, [sp, #4]
	mov	r0, r8
	ldr	r11, .LCPI1_12
.LPC1_12:
	add	r11, pc, r11
	mov	r1, r11
	bl	printf
	movw	r0, #0
	movw	r3, #0
	movt	r0, #16388
	mov	r2, #0
	stmib	sp, {r0, r10}
	movw	r0, #0
	movt	r0, #49120
	str	r0, [sp, #12]
	movw	r0, #0
	movt	r0, #16368
	movt	r3, #16376
	str	r0, [sp, #20]
	add	r0, sp, #112
	str	r10, [sp]
	str	r10, [sp, #16]
	bl	cpowl
	ldr	r6, [sp, #112]
	ldr	r4, [sp, #116]
	ldr	r7, [sp, #120]
	mov	r0, r6
	mov	r2, r6
	mov	r1, r4
	mov	r3, r4
	ldr	r5, [sp, #124]
	bl	__aeabi_dcmpun
	mov	r9, r0
	mov	r0, r7
	mov	r1, r5
	mov	r2, r7
	mov	r3, r5
	bl	__aeabi_dcmpun
	cmp	r0, #0
	mov	r2, r7
	movwne	r2, #0
	mov	r1, #11
	moveq	r2, r7
	str	r1, [sp, #8]
	cmp	r9, #0
	mov	r1, r6
	movwne	r1, #0
	str	r2, [sp, #16]
	moveq	r1, r6
	cmp	r0, #0
	mov	r0, r5
	str	r1, [sp]
	movwne	r0, #0
	mov	r1, r11
	movtne	r0, #32760
	bicne	r5, r0, #-2147483648
	cmp	r9, #0
	mov	r0, r4
	movwne	r0, #0
	mov	r2, #11
	movtne	r0, #32760
	bicne	r4, r0, #-2147483648
	mov	r0, r8
	str	r5, [sp, #20]
	str	r4, [sp, #4]
	bl	printf
	movw	r11, #0
	movw	r0, #26214
	movw	r1, #26214
	movt	r11, #16403
	movt	r1, #26214
	movt	r0, #49181
	mov	r2, #12
	stmib	sp, {r0, r2}
	mov	r0, r8
	strd	r10, r11, [sp, #16]
	str	r1, [sp]
	ldr	r1, .LCPI1_13
.LPC1_13:
	add	r1, pc, r1
	bl	printf
	movw	r0, #58428
	movw	r2, #0
	movw	r9, #0
	movt	r0, #65079
	movw	r1, #30108
	movw	r8, #0
	movt	r2, #16392
	str	r0, [sp, #20]
	movt	r9, #16376
	add	r0, sp, #96
	movt	r1, #34816
	movt	r8, #16388
	str	r2, [sp, #12]
	mov	r2, #0
	mov	r3, r9
	str	r10, [sp]
	stmib	sp, {r8, r10}
	str	r1, [sp, #16]
	bl	__divdc3
	ldr	r6, [sp, #96]
	ldr	r4, [sp, #100]
	ldr	r7, [sp, #104]
	mov	r0, r6
	mov	r2, r6
	mov	r1, r4
	mov	r3, r4
	ldr	r5, [sp, #108]
	bl	__aeabi_dcmpun
	mov	r11, r0
	mov	r0, r7
	mov	r1, r5
	mov	r2, r7
	mov	r3, r5
	bl	__aeabi_dcmpun
	cmp	r0, #0
	mov	r2, r7
	movwne	r2, #0
	mov	r1, #12
	moveq	r2, r7
	str	r1, [sp, #8]
	cmp	r11, #0
	mov	r1, r6
	movwne	r1, #0
	str	r2, [sp, #16]
	moveq	r1, r6
	cmp	r0, #0
	mov	r0, r5
	str	r1, [sp]
	movwne	r0, #0
	mov	r2, #12
	movtne	r0, #32760
	bicne	r5, r0, #-2147483648
	cmp	r11, #0
	mov	r0, r4
	movwne	r0, #0
	str	r5, [sp, #20]
	movtne	r0, #32760
	bicne	r4, r0, #-2147483648
	str	r4, [sp, #4]
	mov	r10, #12
	ldr	r0, .LCPI1_14
	ldr	r1, .LCPI1_15
.LPC1_14:
	add	r0, pc, r0
.LPC1_15:
	add	r1, pc, r1
	bl	printf
	movw	r0, #0
	mov	r1, #0
	movt	r0, #32752
	mov	r2, #0
	str	r0, [sp, #12]
	movw	r0, #0
	movt	r0, #65520
	mov	r3, r9
	str	r0, [sp, #20]
	add	r0, sp, #80
	stm	sp, {r1, r8}
	str	r1, [sp, #8]
	str	r1, [sp, #16]
	bl	__divdc3
	add	r11, sp, #84
	ldr	r6, [sp, #80]
	ldm	r11, {r4, r7, r11}
	mov	r0, r6
	mov	r2, r6
	mov	r1, r4
	mov	r3, r4
	bl	__aeabi_dcmpun
	mov	r5, r0
	mov	r0, r7
	mov	r1, r11
	mov	r2, r7
	mov	r3, r11
	bl	__aeabi_dcmpun
	cmp	r0, #0
	mov	r2, r7
	movwne	r2, #0
	mov	r1, r6
	moveq	r2, r7
	cmp	r5, #0
	movwne	r1, #0
	str	r2, [sp, #16]
	moveq	r1, r6
	cmp	r0, #0
	mov	r0, r11
	str	r10, [sp, #8]
	movwne	r0, #0
	str	r1, [sp]
	movtne	r0, #32760
	bicne	r11, r0, #-2147483648
	cmp	r5, #0
	mov	r0, r4
	movwne	r0, #0
	str	r11, [sp, #20]
	movtne	r0, #32760
	bicne	r4, r0, #-2147483648
	str	r4, [sp, #4]
	mov	r2, #12
	ldr	r0, .LCPI1_16
	ldr	r1, .LCPI1_17
.LPC1_16:
	add	r0, pc, r0
.LPC1_17:
	add	r1, pc, r1
	bl	printf
	movw	r0, #0
	movw	r1, #0
	movt	r0, #16448
	movt	r1, #16512
	bl	cabsf
	mov	r8, r0
	mov	r0, #0
	mov	r1, #1065353216
	bl	cargf
	movw	r3, #0
	mov	r5, r0
	mov	r0, #0
	mov	r1, r9
	mov	r2, #0
	movt	r3, #16388
	bl	cabsl
	movw	r3, #0
	mov	r7, r1
	movw	r1, #0
	mov	r6, r0
	mov	r0, #0
	movt	r1, #49120
	mov	r2, #0
	movt	r3, #16368
	bl	cargl
	mov	r2, r0
	mov	r3, r1
	mov	r0, r6
	mov	r1, r7
	bl	__aeabi_dadd
	mov	r6, r0
	mov	r0, r5
	mov	r7, r1
	bl	__aeabi_f2d
	mov	r5, r0
	mov	r0, r8
	mov	r4, r1
	bl	__aeabi_f2d
	mov	r2, r0
	movw	r0, #0
	mov	r3, #0
	movt	r0, #16400
	str	r3, [sp, #8]
	add	r3, sp, #12
	stm	r3, {r0, r6, r7}
	mov	r3, r1
	str	r5, [sp]
	str	r4, [sp, #4]
	ldr	r0, .LCPI1_18
.LPC1_18:
	add	r0, pc, r0
	bl	printf
	mov	r0, #0
	add	sp, sp, #436
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.7:
.LCPI1_0:
	.long	.L.str.17-(.LPC1_0+8)
.LCPI1_1:
	.long	.L.str.18-(.LPC1_1+8)
.LCPI1_2:
	.long	.L.str.19-(.LPC1_2+8)
.LCPI1_3:
	.long	all-(.LPC1_3+8)
.LCPI1_4:
	.long	.L.str.17-(.LPC1_4+8)
.LCPI1_5:
	.long	.L.str.17-(.LPC1_5+8)
.LCPI1_6:
	.long	.L.str.18-(.LPC1_6+8)
.LCPI1_7:
	.long	.L.str.17-(.LPC1_7+8)
.LCPI1_8:
	.long	.L.str.17-(.LPC1_8+8)
.LCPI1_9:
	.long	.L.str.18-(.LPC1_9+8)
.LCPI1_10:
	.long	.L.str.17-(.LPC1_10+8)
.LCPI1_11:
	.long	.L.str.20-(.LPC1_11+8)
.LCPI1_12:
	.long	.L.str.18-(.LPC1_12+8)
.LCPI1_13:
	.long	.L.str.21-(.LPC1_13+8)
.LCPI1_14:
	.long	.L.str.17-(.LPC1_14+8)
.LCPI1_15:
	.long	.L.str.18-(.LPC1_15+8)
.LCPI1_16:
	.long	.L.str.17-(.LPC1_16+8)
.LCPI1_17:
	.long	.L.str.18-(.LPC1_17+8)
.LCPI1_18:
	.long	.L.str.22-(.LPC1_18+8)
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cantunwind
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"cexp"
	.size	.L.str, 5

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"clog"
	.size	.L.str.1, 5

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"csqrt"
	.size	.L.str.2, 6

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"csin"
	.size	.L.str.3, 5

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"ccos"
	.size	.L.str.4, 5

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"ctan"
	.size	.L.str.5, 5

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"csinh"
	.size	.L.str.6, 6

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"ccosh"
	.size	.L.str.7, 6

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"ctanh"
	.size	.L.str.8, 6

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"casin"
	.size	.L.str.9, 6

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"cacos"
	.size	.L.str.10, 6

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	"catan"
	.size	.L.str.11, 6

	.type	.L.str.12,%object               @ @.str.12
.L.str.12:
	.asciz	"casinh"
	.size	.L.str.12, 7

	.type	.L.str.13,%object               @ @.str.13
.L.str.13:
	.asciz	"cacosh"
	.size	.L.str.13, 7

	.type	.L.str.14,%object               @ @.str.14
.L.str.14:
	.asciz	"catanh"
	.size	.L.str.14, 7

	.type	.L.str.15,%object               @ @.str.15
.L.str.15:
	.asciz	"conj"
	.size	.L.str.15, 5

	.type	.L.str.16,%object               @ @.str.16
.L.str.16:
	.asciz	"cproj"
	.size	.L.str.16, 6

	.type	all,%object                     @ @all
	.data
	.globl	all
	.p2align	2, 0x0
all:
	.long	.L.str
	.long	cexp
	.long	cexpf
	.long	cexpl
	.long	.L.str.1
	.long	clog
	.long	clogf
	.long	clogl
	.long	.L.str.2
	.long	csqrt
	.long	csqrtf
	.long	csqrtl
	.long	.L.str.3
	.long	csin
	.long	csinf
	.long	csinl
	.long	.L.str.4
	.long	ccos
	.long	ccosf
	.long	ccosl
	.long	.L.str.5
	.long	ctan
	.long	ctanf
	.long	ctanl
	.long	.L.str.6
	.long	csinh
	.long	csinhf
	.long	csinhl
	.long	.L.str.7
	.long	ccosh
	.long	ccoshf
	.long	ccoshl
	.long	.L.str.8
	.long	ctanh
	.long	ctanhf
	.long	ctanhl
	.long	.L.str.9
	.long	casin
	.long	casinf
	.long	casinl
	.long	.L.str.10
	.long	cacos
	.long	cacosf
	.long	cacosl
	.long	.L.str.11
	.long	catan
	.long	catanf
	.long	catanl
	.long	.L.str.12
	.long	casinh
	.long	casinhf
	.long	casinhl
	.long	.L.str.13
	.long	cacosh
	.long	cacoshf
	.long	cacoshl
	.long	.L.str.14
	.long	catanh
	.long	catanhf
	.long	catanhl
	.long	.L.str.15
	.long	conj
	.long	conjf
	.long	conjl
	.long	.L.str.16
	.long	cproj
	.long	cprojf
	.long	cprojl
	.size	all, 272

	.type	.L.str.17,%object               @ @.str.17
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.17:
	.asciz	" %s(%.*g, %.*g)"
	.size	.L.str.17, 16

	.type	.L.str.18,%object               @ @.str.18
.L.str.18:
	.zero	1
	.size	.L.str.18, 1

	.type	.L.str.19,%object               @ @.str.19
.L.str.19:
	.asciz	" %.12g %.12g %g %g\n"
	.size	.L.str.19, 20

	.type	.L.str.20,%object               @ @.str.20
.L.str.20:
	.asciz	"cpow"
	.size	.L.str.20, 5

	.type	.L.str.21,%object               @ @.str.21
.L.str.21:
	.asciz	"\n"
	.size	.L.str.21, 2

	.type	.L.str.22,%object               @ @.str.22
.L.str.22:
	.asciz	"\n%g %g %g %.12g\n"
	.size	.L.str.22, 17

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym cexp
	.addrsig_sym cexpf
	.addrsig_sym cexpl
	.addrsig_sym clog
	.addrsig_sym clogf
	.addrsig_sym clogl
	.addrsig_sym csqrt
	.addrsig_sym csqrtf
	.addrsig_sym csqrtl
	.addrsig_sym csin
	.addrsig_sym csinf
	.addrsig_sym csinl
	.addrsig_sym ccos
	.addrsig_sym ccosf
	.addrsig_sym ccosl
	.addrsig_sym ctan
	.addrsig_sym ctanf
	.addrsig_sym ctanl
	.addrsig_sym csinh
	.addrsig_sym csinhf
	.addrsig_sym csinhl
	.addrsig_sym ccosh
	.addrsig_sym ccoshf
	.addrsig_sym ccoshl
	.addrsig_sym ctanh
	.addrsig_sym ctanhf
	.addrsig_sym ctanhl
	.addrsig_sym casin
	.addrsig_sym casinf
	.addrsig_sym casinl
	.addrsig_sym cacos
	.addrsig_sym cacosf
	.addrsig_sym cacosl
	.addrsig_sym catan
	.addrsig_sym catanf
	.addrsig_sym catanl
	.addrsig_sym casinh
	.addrsig_sym casinhf
	.addrsig_sym casinhl
	.addrsig_sym cacosh
	.addrsig_sym cacoshf
	.addrsig_sym cacoshl
	.addrsig_sym catanh
	.addrsig_sym catanhf
	.addrsig_sym catanhl
	.addrsig_sym conj
	.addrsig_sym conjf
	.addrsig_sym conjl
	.addrsig_sym cproj
	.addrsig_sym cprojf
	.addrsig_sym cprojl
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals
