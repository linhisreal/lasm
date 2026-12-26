# exit: 3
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
	.file	"throws.cpp"
	.globl	_Z4deepi                        @ -- Begin function _Z4deepi
	.p2align	2
	.type	_Z4deepi,%function
	.code	32                              @ @_Z4deepi
_Z4deepi:
.Lfunc_begin0:
	.fnstart
@ %bb.0:
	.save	{r4, r6, r7, lr}
	push	{r4, r6, r7, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r4, r0
	ldr	r0, .LCPI0_0
	ldr	r1, .LCPI0_1
.LPC0_0:
	add	r0, pc, r0
.LPC0_1:
	add	r1, pc, r1
	bl	printf
	mov	r0, r4
	bl	__aeabi_i2d
	movw	r3, #0
	mov	r2, #0
	movt	r3, #16376
	bl	__aeabi_dmul
                                        @ kill: def $r0 killed $r0 killed $r0_r1 def $r0_r1
	cmp	r4, #0
                                        @ kill: def $r1 killed $r1 killed $r0_r1 def $r0_r1
	strd	r0, r1, [sp]
	beq	.LBB0_3
@ %bb.1:
.Ltmp0:
	sub	r0, r4, #1
	bl	_Z4deepi
.Ltmp1:
@ %bb.2:
	mov	r4, r0
	ldrd	r6, r7, [sp]
	ldr	r0, .LCPI0_3
	ldr	r1, .LCPI0_4
.LPC0_3:
	add	r0, pc, r0
.LPC0_4:
	add	r1, pc, r1
	bl	printf
	mov	r0, r6
	mov	r1, r7
	bl	__aeabi_d2iz
	add	r0, r4, r0
	add	sp, sp, #8
	pop	{r4, r6, r7, pc}
.LBB0_3:
	mov	r0, #4
	bl	__cxa_allocate_exception
	mov	r1, #7
	str	r1, [r0]
.Ltmp3:
	ldr	r1, .LCPI0_2
	mov	r2, #0
.LPC0_2:
	ldr	r1, [pc, r1]
	bl	__cxa_throw
.Ltmp4:
@ %bb.4:
.LBB0_5:
.Ltmp2:
	b	.LBB0_7
.LBB0_6:
.Ltmp5:
.LBB0_7:
	ldr	r0, .LCPI0_5
	ldr	r1, .LCPI0_6
.LPC0_5:
	add	r0, pc, r0
.LPC0_6:
	add	r1, pc, r1
	bl	printf
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.8:
.LCPI0_0:
	.long	.L.str.36-(.LPC0_0+8)
.LCPI0_1:
	.long	.L.str-(.LPC0_1+8)
.LCPI0_2:
.Ltmp171:
	.long	_ZTIi(GOT_PREL)-((.LPC0_2+8)-.Ltmp171)
.LCPI0_3:
	.long	.L.str.37-(.LPC0_3+8)
.LCPI0_4:
	.long	.L.str-(.LPC0_4+8)
.LCPI0_5:
	.long	.L.str.37-(.LPC0_5+8)
.LCPI0_6:
	.long	.L.str-(.LPC0_6+8)
.Lfunc_end0:
	.size	_Z4deepi, .Lfunc_end0-_Z4deepi
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table0:
.Lexception0:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end0-.Lcst_begin0
.Lcst_begin0:
	.uleb128 .Lfunc_begin0-.Lfunc_begin0    @ >> Call Site 1 <<
	.uleb128 .Ltmp0-.Lfunc_begin0           @   Call between .Lfunc_begin0 and .Ltmp0
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp0-.Lfunc_begin0           @ >> Call Site 2 <<
	.uleb128 .Ltmp1-.Ltmp0                  @   Call between .Ltmp0 and .Ltmp1
	.uleb128 .Ltmp2-.Lfunc_begin0           @     jumps to .Ltmp2
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp1-.Lfunc_begin0           @ >> Call Site 3 <<
	.uleb128 .Ltmp3-.Ltmp1                  @   Call between .Ltmp1 and .Ltmp3
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp3-.Lfunc_begin0           @ >> Call Site 4 <<
	.uleb128 .Ltmp4-.Ltmp3                  @   Call between .Ltmp3 and .Ltmp4
	.uleb128 .Ltmp5-.Lfunc_begin0           @     jumps to .Ltmp5
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp4-.Lfunc_begin0           @ >> Call Site 5 <<
	.uleb128 .Lfunc_end0-.Ltmp4             @   Call between .Ltmp4 and .Lfunc_end0
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end0:
	.p2align	2
	.fnend
                                        @ -- End function
	.globl	_Z2fnv                          @ -- Begin function _Z2fnv
	.p2align	2
	.type	_Z2fnv,%function
	.code	32                              @ @_Z2fnv
_Z2fnv:
.Lfunc_begin1:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r0, #8
	bl	__cxa_allocate_exception
	mov	r4, r0
.Ltmp6:
	ldr	r1, .LCPI1_0
.LPC1_0:
	add	r1, pc, r1
	bl	_ZNSt13runtime_errorC1EPKc
.Ltmp7:
@ %bb.1:
	ldr	r1, .LCPI1_1
	mov	r0, r4
.LPC1_1:
	ldr	r1, [pc, r1]
	ldr	r2, .LCPI1_2
.LPC1_2:
	ldr	r2, [pc, r2]
	bl	__cxa_throw
.LBB1_2:
.Ltmp8:
	mov	r0, r4
	bl	__cxa_free_exception
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.3:
.LCPI1_0:
	.long	.L.str.1-(.LPC1_0+8)
.LCPI1_1:
.Ltmp172:
	.long	_ZTISt13runtime_error(GOT_PREL)-((.LPC1_1+8)-.Ltmp172)
.LCPI1_2:
.Ltmp173:
	.long	_ZNSt13runtime_errorD1Ev(GOT_PREL)-((.LPC1_2+8)-.Ltmp173)
.Lfunc_end1:
	.size	_Z2fnv, .Lfunc_end1-_Z2fnv
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table1:
.Lexception1:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end1-.Lcst_begin1
.Lcst_begin1:
	.uleb128 .Lfunc_begin1-.Lfunc_begin1    @ >> Call Site 1 <<
	.uleb128 .Ltmp6-.Lfunc_begin1           @   Call between .Lfunc_begin1 and .Ltmp6
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp6-.Lfunc_begin1           @ >> Call Site 2 <<
	.uleb128 .Ltmp7-.Ltmp6                  @   Call between .Ltmp6 and .Ltmp7
	.uleb128 .Ltmp8-.Lfunc_begin1           @     jumps to .Ltmp8
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp7-.Lfunc_begin1           @ >> Call Site 3 <<
	.uleb128 .Lfunc_end1-.Ltmp7             @   Call between .Ltmp7 and .Lfunc_end1
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end1:
	.p2align	2
	.fnend
                                        @ -- End function
	.globl	_Z11with_floatsddi              @ -- Begin function _Z11with_floatsddi
	.p2align	2
	.type	_Z11with_floatsddi,%function
	.code	32                              @ @_Z11with_floatsddi
_Z11with_floatsddi:
.Lfunc_begin2:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#12
	sub	sp, sp, #12
	mov	r5, r0
	mov	r0, #4
	mov	r6, r3
	mov	r7, r2
	mov	r4, r1
	bl	__cxa_allocate_exception
	ldr	r9, [sp, #48]
	mov	r1, #1
	str	r1, [r0]
.Ltmp9:
	ldr	r1, .LCPI2_0
	mov	r2, #0
.LPC2_0:
	ldr	r1, [pc, r1]
	bl	__cxa_throw
.Ltmp10:
	b	.LBB2_3
.LBB2_1:
.Ltmp11:
	cmp	r1, #1
	bne	.LBB2_6
@ %bb.2:
	bl	__cxa_begin_catch
	ldr	r8, [r0]
	bl	__cxa_end_catch
	mov	r0, #4
	bl	__cxa_allocate_exception
	mov	r1, #3
	str	r1, [r0]
.Ltmp12:
	ldr	r1, .LCPI2_1
	mov	r2, #0
.LPC2_1:
	ldr	r1, [pc, r1]
	bl	__cxa_throw
.Ltmp13:
.LBB2_3:
.LBB2_4:
.Ltmp14:
	cmp	r1, #1
	bne	.LBB2_6
@ %bb.5:
	movw	r1, #51719
	movt	r1, #15258
	smull	r10, r11, r9, r1
	bl	__cxa_begin_catch
	ldr	r9, [r0]
	bl	__cxa_end_catch
	mov	r0, r5
	mov	r1, r4
	mov	r2, r7
	mov	r3, r6
	bl	__aeabi_dmul
	mov	r2, r5
	mov	r3, r4
	bl	__aeabi_dadd
	mov	r2, r5
	mov	r3, r4
	bl	__aeabi_dadd
	mov	r2, r5
	mov	r3, r4
	bl	__aeabi_dadd
	mov	r2, r5
	mov	r3, r4
	bl	__aeabi_dadd
	strd	r10, r11, [sp]
	mov	r2, r0
	ldr	r0, .LCPI2_2
	mov	r3, r1
.LPC2_2:
	add	r0, pc, r0
	bl	printf
	add	r0, r8, r8, lsl #2
	add	r1, r9, r9, lsl #2
	lsl	r0, r0, #1
	add	r0, r0, r1, lsl #1
	add	r0, r0, #2
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB2_6:
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.7:
.LCPI2_0:
.Ltmp174:
	.long	_ZTIi(GOT_PREL)-((.LPC2_0+8)-.Ltmp174)
.LCPI2_1:
.Ltmp175:
	.long	_ZTIi(GOT_PREL)-((.LPC2_1+8)-.Ltmp175)
.LCPI2_2:
	.long	.L.str.2-(.LPC2_2+8)
.Lfunc_end2:
	.size	_Z11with_floatsddi, .Lfunc_end2-_Z11with_floatsddi
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table2:
.Lexception2:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase0-.Lttbaseref0
.Lttbaseref0:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end2-.Lcst_begin2
.Lcst_begin2:
	.uleb128 .Lfunc_begin2-.Lfunc_begin2    @ >> Call Site 1 <<
	.uleb128 .Ltmp9-.Lfunc_begin2           @   Call between .Lfunc_begin2 and .Ltmp9
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp9-.Lfunc_begin2           @ >> Call Site 2 <<
	.uleb128 .Ltmp10-.Ltmp9                 @   Call between .Ltmp9 and .Ltmp10
	.uleb128 .Ltmp11-.Lfunc_begin2          @     jumps to .Ltmp11
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp10-.Lfunc_begin2          @ >> Call Site 3 <<
	.uleb128 .Ltmp12-.Ltmp10                @   Call between .Ltmp10 and .Ltmp12
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp12-.Lfunc_begin2          @ >> Call Site 4 <<
	.uleb128 .Ltmp13-.Ltmp12                @   Call between .Ltmp12 and .Ltmp13
	.uleb128 .Ltmp14-.Lfunc_begin2          @     jumps to .Ltmp14
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp13-.Lfunc_begin2          @ >> Call Site 5 <<
	.uleb128 .Lfunc_end2-.Ltmp13            @   Call between .Ltmp13 and .Lfunc_end2
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end2:
	.byte	0                               @ >> Action Record 1 <<
                                        @   Cleanup
	.byte	0                               @   No further actions
	.byte	1                               @ >> Action Record 2 <<
                                        @   Catch TypeInfo 1
	.byte	125                             @   Continue to action 1
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	_ZTIi(target2)                  @ TypeInfo 1
.Lttbase0:
	.p2align	2
	.fnend
                                        @ -- End function
	.globl	_Z5climbi                       @ -- Begin function _Z5climbi
	.p2align	2
	.type	_Z5climbi,%function
	.code	32                              @ @_Z5climbi
_Z5climbi:
.Lfunc_begin3:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, .LCPI3_0
	ldr	r1, .LCPI3_1
.LPC3_0:
	add	r0, pc, r0
.LPC3_1:
	add	r1, pc, r1
	bl	printf
	cmp	r4, #5
	beq	.LBB3_4
@ %bb.1:
	cmp	r4, #3
	beq	.LBB3_5
@ %bb.2:
.Ltmp20:
	add	r0, r4, #1
	bl	_Z5climbi
.Ltmp21:
@ %bb.3:
	ldr	r0, .LCPI3_5
	ldr	r1, .LCPI3_6
.LPC3_5:
	add	r0, pc, r0
.LPC3_6:
	add	r1, pc, r1
	pop	{r4, lr}
	b	printf
.LBB3_4:
	mov	r0, #4
	bl	__cxa_allocate_exception
	mov	r1, #42
	str	r1, [r0]
.Ltmp15:
	ldr	r1, .LCPI3_9
	mov	r2, #0
.LPC3_9:
	ldr	r1, [pc, r1]
	bl	__cxa_throw
.Ltmp16:
	b	.LBB3_6
.LBB3_5:
	mov	r0, #8
	bl	__cxa_allocate_exception
	ldr	r2, .LCPI3_2
	mov	r1, #9
.LPC3_2:
	add	r2, pc, r2
	add	r2, r2, #8
	str	r2, [r0]
	str	r1, [r0, #4]
.Ltmp17:
	ldr	r1, .LCPI3_3
	ldr	r2, .LCPI3_4
.LPC3_3:
	add	r1, pc, r1
.LPC3_4:
	add	r2, pc, r2
	bl	__cxa_throw
.Ltmp18:
.LBB3_6:
.LBB3_7:
.Ltmp19:
	b	.LBB3_9
.LBB3_8:
.Ltmp22:
.LBB3_9:
	ldr	r0, .LCPI3_7
	ldr	r1, .LCPI3_8
.LPC3_7:
	add	r0, pc, r0
.LPC3_8:
	add	r1, pc, r1
	bl	printf
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.10:
.LCPI3_0:
	.long	.L.str.36-(.LPC3_0+8)
.LCPI3_1:
	.long	.L.str.3-(.LPC3_1+8)
.LCPI3_2:
	.long	_ZTV5Worse-(.LPC3_2+8)
.LCPI3_3:
	.long	_ZTI5Worse-(.LPC3_3+8)
.LCPI3_4:
	.long	_ZN5FaultD2Ev-(.LPC3_4+8)
.LCPI3_5:
	.long	.L.str.37-(.LPC3_5+8)
.LCPI3_6:
	.long	.L.str.3-(.LPC3_6+8)
.LCPI3_7:
	.long	.L.str.37-(.LPC3_7+8)
.LCPI3_8:
	.long	.L.str.3-(.LPC3_8+8)
.LCPI3_9:
.Ltmp176:
	.long	_ZTIi(GOT_PREL)-((.LPC3_9+8)-.Ltmp176)
.Lfunc_end3:
	.size	_Z5climbi, .Lfunc_end3-_Z5climbi
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table3:
.Lexception3:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end3-.Lcst_begin3
.Lcst_begin3:
	.uleb128 .Ltmp20-.Lfunc_begin3          @ >> Call Site 1 <<
	.uleb128 .Ltmp21-.Ltmp20                @   Call between .Ltmp20 and .Ltmp21
	.uleb128 .Ltmp22-.Lfunc_begin3          @     jumps to .Ltmp22
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp21-.Lfunc_begin3          @ >> Call Site 2 <<
	.uleb128 .Ltmp15-.Ltmp21                @   Call between .Ltmp21 and .Ltmp15
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp15-.Lfunc_begin3          @ >> Call Site 3 <<
	.uleb128 .Ltmp16-.Ltmp15                @   Call between .Ltmp15 and .Ltmp16
	.uleb128 .Ltmp22-.Lfunc_begin3          @     jumps to .Ltmp22
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp16-.Lfunc_begin3          @ >> Call Site 4 <<
	.uleb128 .Ltmp17-.Ltmp16                @   Call between .Ltmp16 and .Ltmp17
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp17-.Lfunc_begin3          @ >> Call Site 5 <<
	.uleb128 .Ltmp18-.Ltmp17                @   Call between .Ltmp17 and .Ltmp18
	.uleb128 .Ltmp19-.Lfunc_begin3          @     jumps to .Ltmp19
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp18-.Lfunc_begin3          @ >> Call Site 6 <<
	.uleb128 .Lfunc_end3-.Ltmp18            @   Call between .Ltmp18 and .Lfunc_end3
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end3:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZN5FaultD2Ev,"axG",%progbits,_ZN5FaultD2Ev,comdat
	.weak	_ZN5FaultD2Ev                   @ -- Begin function _ZN5FaultD2Ev
	.p2align	2
	.type	_ZN5FaultD2Ev,%function
	.code	32                              @ @_ZN5FaultD2Ev
_ZN5FaultD2Ev:
	.fnstart
@ %bb.0:
	bx	lr
.Lfunc_end4:
	.size	_ZN5FaultD2Ev, .Lfunc_end4-_ZN5FaultD2Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.text
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
.Lfunc_begin4:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#52
	sub	sp, sp, #52
.Ltmp23:
	mov	r0, #1
	bl	_Z5climbi
.Ltmp24:
	b	.LBB5_3
.LBB5_1:
.Ltmp25:
	cmp	r1, #1
	bne	.LBB5_672
@ %bb.2:
	bl	__cxa_begin_catch
	ldr	r1, [r0, #4]
	ldr	r0, .LCPI5_322
.LPC5_0:
	add	r0, pc, r0
	bl	printf
	bl	__cxa_end_catch
.LBB5_3:
	ldr	r0, .LCPI5_323
	ldr	r1, .LCPI5_324
.LPC5_1:
	add	r0, pc, r0
.LPC5_2:
	add	r1, pc, r1
	bl	printf
.Ltmp26:
	mov	r0, #4
	bl	_Z5climbi
.Ltmp27:
	b	.LBB5_20
.LBB5_4:
.Ltmp28:
	cmp	r1, #9
	bne	.LBB5_6
@ %bb.5:
	bl	__cxa_begin_catch
	ldr	r1, [r0, #4]
	ldr	r0, .LCPI5_325
.LPC5_3:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_19
.LBB5_6:
	cmp	r1, #8
	bne	.LBB5_8
@ %bb.7:
	bl	__cxa_begin_catch
	ldr	r1, [r0, #4]
	ldr	r0, .LCPI5_326
.LPC5_4:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_19
.LBB5_8:
	cmp	r1, #7
	bne	.LBB5_10
@ %bb.9:
	bl	__cxa_begin_catch
	mov	r1, r0
	cmp	r0, #0
	ldr	r0, .LCPI5_327
	movwne	r1, #1
.LPC5_5:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_19
.LBB5_10:
	cmp	r1, #6
	bne	.LBB5_12
@ %bb.11:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI5_328
.LPC5_6:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_19
.LBB5_12:
	cmp	r1, #5
	bne	.LBB5_14
@ %bb.13:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI5_329
.LPC5_7:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_19
.LBB5_14:
	cmp	r1, #4
	bne	.LBB5_16
@ %bb.15:
	bl	__cxa_begin_catch
	ldrd	r2, r3, [r0]
	ldr	r0, .LCPI5_330
.LPC5_8:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_19
.LBB5_16:
	mov	r4, r1
	bl	__cxa_begin_catch
	cmp	r4, #3
	bne	.LBB5_18
@ %bb.17:
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	blx	r1
	mov	r1, r0
	ldr	r0, .LCPI5_331
.LPC5_9:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_19
.LBB5_18:
	ldr	r0, .LCPI5_332
.LPC5_10:
	add	r0, pc, r0
	bl	printf
.LBB5_19:
	bl	__cxa_end_catch
.LBB5_20:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI5_333
	ldr	r1, .LCPI5_334
.LPC5_11:
	add	r0, pc, r0
.LPC5_12:
	add	r1, pc, r1
	bl	printf
	ldr	r0, .LCPI5_335
	ldr	r1, .LCPI5_336
.LPC5_13:
	add	r0, pc, r0
.LPC5_14:
	add	r1, pc, r1
	bl	printf
	mov	r0, #20
	bl	__cxa_allocate_exception
	ldr	r7, .LCPI5_337
	mov	r1, #2
	mov	r3, #3
	mov	r2, #1
.LPC5_15:
	add	r7, pc, r7
	str	r1, [r0, #12]
	add	r8, r7, #24
	add	r7, r7, #8
	str	r7, [sp, #8]                    @ 4-byte Spill
	str	r7, [r0]
	stmib	r0, {r2, r8}
	str	r3, [r0, #16]
.Ltmp29:
	ldr	r1, .LCPI5_338
	ldr	r2, .LCPI5_339
.LPC5_16:
	add	r1, pc, r1
.LPC5_17:
	add	r2, pc, r2
	bl	__cxa_throw
.Ltmp30:
@ %bb.21:
.LBB5_22:
.Ltmp31:
	mov	r4, r0
	ldr	r0, .LCPI5_340
	mov	r5, r1
	ldr	r1, .LCPI5_341
.LPC5_19:
	add	r0, pc, r0
.LPC5_20:
	add	r1, pc, r1
	bl	printf
	mov	r0, r4
	cmp	r5, #9
	bne	.LBB5_24
@ %bb.23:
	bl	__cxa_begin_catch
	ldr	r1, [r0, #4]
	ldr	r0, .LCPI5_342
.LPC5_18:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_37
.LBB5_24:
	cmp	r5, #8
	bne	.LBB5_26
@ %bb.25:
	bl	__cxa_begin_catch
	ldr	r1, [r0, #4]
	ldr	r0, .LCPI5_343
.LPC5_21:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_37
.LBB5_26:
	cmp	r5, #7
	bne	.LBB5_28
@ %bb.27:
	bl	__cxa_begin_catch
	mov	r1, r0
	cmp	r0, #0
	ldr	r0, .LCPI5_344
	movwne	r1, #1
.LPC5_22:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_37
.LBB5_28:
	cmp	r5, #6
	bne	.LBB5_30
@ %bb.29:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI5_345
.LPC5_23:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_37
.LBB5_30:
	cmp	r5, #5
	bne	.LBB5_32
@ %bb.31:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI5_346
.LPC5_24:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_37
.LBB5_32:
	cmp	r5, #4
	bne	.LBB5_34
@ %bb.33:
	bl	__cxa_begin_catch
	ldrd	r2, r3, [r0]
	ldr	r0, .LCPI5_347
.LPC5_25:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_37
.LBB5_34:
	bl	__cxa_begin_catch
	cmp	r5, #3
	bne	.LBB5_36
@ %bb.35:
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	blx	r1
	mov	r1, r0
	ldr	r0, .LCPI5_348
.LPC5_26:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_37
.LBB5_36:
	ldr	r0, .LCPI5_349
.LPC5_27:
	add	r0, pc, r0
	bl	printf
.LBB5_37:
	bl	__cxa_end_catch
	mov	r0, #10
	mov	r9, #9
	bl	putchar
	ldr	r0, .LCPI5_350
	ldr	r1, .LCPI5_351
.LPC5_28:
	add	r0, pc, r0
.LPC5_29:
	add	r1, pc, r1
	bl	printf
	ldr	r0, .LCPI5_352
	ldr	r1, .LCPI5_353
.LPC5_30:
	add	r0, pc, r0
.LPC5_31:
	add	r1, pc, r1
	bl	printf
	mov	r0, #24
	bl	__cxa_allocate_exception
	ldr	r7, .LCPI5_354
	mov	r1, #1
	mov	r2, #5
	mov	r3, #4
.LPC5_32:
	add	r7, pc, r7
	str	r2, [r0, #12]
	add	r6, r7, #52
	add	r5, r7, #12
	add	r7, r7, #32
	str	r5, [r0]
	stmib	r0, {r3, r7}
	str	r6, [r0, #16]
	str	r1, [r0, #20]
.Ltmp32:
	ldr	r1, .LCPI5_355
	ldr	r2, .LCPI5_356
.LPC5_33:
	add	r1, pc, r1
.LPC5_34:
	add	r2, pc, r2
	bl	__cxa_throw
.Ltmp33:
@ %bb.38:
.LBB5_39:
.Ltmp34:
	mov	r4, r0
	ldr	r0, .LCPI5_357
	mov	r5, r1
	ldr	r1, .LCPI5_358
.LPC5_36:
	add	r0, pc, r0
.LPC5_37:
	add	r1, pc, r1
	bl	printf
	mov	r0, r4
	cmp	r5, r9
	bne	.LBB5_41
@ %bb.40:
	bl	__cxa_begin_catch
	ldr	r1, [r0, #4]
	ldr	r0, .LCPI5_359
.LPC5_35:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_54
.LBB5_41:
	cmp	r5, #8
	bne	.LBB5_43
@ %bb.42:
	bl	__cxa_begin_catch
	ldr	r1, [r0, #4]
	ldr	r0, .LCPI5_360
.LPC5_38:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_54
.LBB5_43:
	cmp	r5, #7
	bne	.LBB5_45
@ %bb.44:
	bl	__cxa_begin_catch
	mov	r1, r0
	cmp	r0, #0
	ldr	r0, .LCPI5_361
	movwne	r1, #1
.LPC5_39:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_54
.LBB5_45:
	cmp	r5, #6
	bne	.LBB5_47
@ %bb.46:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI5_362
.LPC5_40:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_54
.LBB5_47:
	cmp	r5, #5
	bne	.LBB5_49
@ %bb.48:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI5_363
.LPC5_41:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_54
.LBB5_49:
	cmp	r5, #4
	bne	.LBB5_51
@ %bb.50:
	bl	__cxa_begin_catch
	ldrd	r2, r3, [r0]
	ldr	r0, .LCPI5_364
.LPC5_42:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_54
.LBB5_51:
	bl	__cxa_begin_catch
	cmp	r5, #3
	bne	.LBB5_53
@ %bb.52:
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	blx	r1
	mov	r1, r0
	ldr	r0, .LCPI5_365
.LPC5_43:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_54
.LBB5_53:
	ldr	r0, .LCPI5_366
.LPC5_44:
	add	r0, pc, r0
	bl	printf
.LBB5_54:
	bl	__cxa_end_catch
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI5_367
	ldr	r1, .LCPI5_368
.LPC5_45:
	add	r0, pc, r0
.LPC5_46:
	add	r1, pc, r1
	bl	printf
	ldr	r0, .LCPI5_369
	ldr	r1, .LCPI5_370
.LPC5_47:
	add	r0, pc, r0
.LPC5_48:
	add	r1, pc, r1
	bl	printf
	mov	r0, #8
	bl	__cxa_allocate_exception
	ldr	r2, .LCPI5_371
	mov	r1, #1
.LPC5_49:
	add	r2, pc, r2
	add	r2, r2, #8
	str	r2, [r0]
	str	r1, [r0, #4]
.Ltmp35:
	ldr	r1, .LCPI5_372
	ldr	r2, .LCPI5_373
.LPC5_50:
	add	r1, pc, r1
.LPC5_51:
	add	r2, pc, r2
	bl	__cxa_throw
.Ltmp36:
@ %bb.55:
.LBB5_56:
.Ltmp37:
	mov	r4, r0
	ldr	r0, .LCPI5_374
	mov	r5, r1
	ldr	r1, .LCPI5_375
.LPC5_53:
	add	r0, pc, r0
.LPC5_54:
	add	r1, pc, r1
	bl	printf
	mov	r0, r4
	cmp	r5, r9
	bne	.LBB5_58
@ %bb.57:
	bl	__cxa_begin_catch
	ldr	r1, [r0, #4]
	ldr	r0, .LCPI5_376
.LPC5_52:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_71
.LBB5_58:
	cmp	r5, #8
	bne	.LBB5_60
@ %bb.59:
	bl	__cxa_begin_catch
	ldr	r1, [r0, #4]
	ldr	r0, .LCPI5_377
.LPC5_55:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_71
.LBB5_60:
	cmp	r5, #7
	bne	.LBB5_62
@ %bb.61:
	bl	__cxa_begin_catch
	mov	r1, r0
	cmp	r0, #0
	ldr	r0, .LCPI5_378
	movwne	r1, #1
.LPC5_56:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_71
.LBB5_62:
	cmp	r5, #6
	bne	.LBB5_64
@ %bb.63:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI5_379
.LPC5_57:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_71
.LBB5_64:
	cmp	r5, #5
	bne	.LBB5_66
@ %bb.65:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI5_380
.LPC5_58:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_71
.LBB5_66:
	cmp	r5, #4
	bne	.LBB5_68
@ %bb.67:
	bl	__cxa_begin_catch
	ldrd	r2, r3, [r0]
	ldr	r0, .LCPI5_381
.LPC5_59:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_71
.LBB5_68:
	bl	__cxa_begin_catch
	cmp	r5, #3
	bne	.LBB5_70
@ %bb.69:
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	blx	r1
	mov	r1, r0
	ldr	r0, .LCPI5_382
.LPC5_60:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_71
.LBB5_70:
	ldr	r0, .LCPI5_383
.LPC5_61:
	add	r0, pc, r0
	bl	printf
.LBB5_71:
	bl	__cxa_end_catch
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI5_384
	ldr	r1, .LCPI5_385
.LPC5_62:
	add	r0, pc, r0
.LPC5_63:
	add	r1, pc, r1
	bl	printf
	ldr	r0, .LCPI5_386
	ldr	r1, .LCPI5_387
.LPC5_64:
	add	r0, pc, r0
.LPC5_65:
	add	r1, pc, r1
	bl	printf
	mov	r0, #16
	bl	__cxa_allocate_exception
	ldr	r2, .LCPI5_388
	mov	r1, #1
	str	r1, [r0, #12]
.LPC5_66:
	add	r2, pc, r2
	add	r3, r2, #24
	add	r2, r2, #8
	str	r2, [r0]
	stmib	r0, {r1, r3}
.Ltmp38:
	ldr	r1, .LCPI5_389
	ldr	r2, .LCPI5_390
.LPC5_67:
	add	r1, pc, r1
.LPC5_68:
	add	r2, pc, r2
	bl	__cxa_throw
.Ltmp39:
@ %bb.72:
.LBB5_73:
.Ltmp40:
	mov	r4, r0
	ldr	r0, .LCPI5_391
	mov	r5, r1
	ldr	r1, .LCPI5_392
.LPC5_70:
	add	r0, pc, r0
.LPC5_71:
	add	r1, pc, r1
	bl	printf
	mov	r0, r4
	cmp	r5, r9
	bne	.LBB5_75
@ %bb.74:
	bl	__cxa_begin_catch
	ldr	r1, [r0, #4]
	ldr	r0, .LCPI5_393
.LPC5_69:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_88
.LBB5_75:
	cmp	r5, #8
	bne	.LBB5_77
@ %bb.76:
	bl	__cxa_begin_catch
	ldr	r1, [r0, #4]
	ldr	r0, .LCPI5_394
.LPC5_72:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_88
.LBB5_77:
	cmp	r5, #7
	bne	.LBB5_79
@ %bb.78:
	bl	__cxa_begin_catch
	mov	r1, r0
	cmp	r0, #0
	ldr	r0, .LCPI5_395
	movwne	r1, #1
.LPC5_73:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_88
.LBB5_79:
	cmp	r5, #6
	bne	.LBB5_81
@ %bb.80:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI5_396
.LPC5_74:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_88
.LBB5_81:
	cmp	r5, #5
	bne	.LBB5_83
@ %bb.82:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI5_397
.LPC5_75:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_88
.LBB5_83:
	cmp	r5, #4
	bne	.LBB5_85
@ %bb.84:
	bl	__cxa_begin_catch
	ldrd	r2, r3, [r0]
	ldr	r0, .LCPI5_398
.LPC5_76:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_88
.LBB5_85:
	bl	__cxa_begin_catch
	cmp	r5, #3
	bne	.LBB5_87
@ %bb.86:
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	blx	r1
	mov	r1, r0
	ldr	r0, .LCPI5_399
.LPC5_77:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_88
.LBB5_87:
	ldr	r0, .LCPI5_400
.LPC5_78:
	add	r0, pc, r0
	bl	printf
.LBB5_88:
	bl	__cxa_end_catch
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI5_401
	ldr	r1, .LCPI5_402
.LPC5_79:
	add	r0, pc, r0
.LPC5_80:
	add	r1, pc, r1
	bl	printf
	ldr	r0, .LCPI5_403
	ldr	r1, .LCPI5_404
.LPC5_81:
	add	r0, pc, r0
.LPC5_82:
	add	r1, pc, r1
	bl	printf
	mov	r0, #4
	bl	__cxa_allocate_exception
	mov	r1, #0
	str	r1, [r0]
.Ltmp41:
	ldr	r1, .LCPI5_405
	mov	r2, #0
.LPC5_83:
	add	r1, pc, r1
	bl	__cxa_throw
.Ltmp42:
@ %bb.89:
.LBB5_90:
.Ltmp43:
	mov	r4, r0
	ldr	r0, .LCPI5_406
	mov	r5, r1
	ldr	r1, .LCPI5_407
.LPC5_85:
	add	r0, pc, r0
.LPC5_86:
	add	r1, pc, r1
	bl	printf
	mov	r0, r4
	cmp	r5, r9
	bne	.LBB5_92
@ %bb.91:
	bl	__cxa_begin_catch
	ldr	r1, [r0, #4]
	ldr	r0, .LCPI5_408
.LPC5_84:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_105
.LBB5_92:
	cmp	r5, #8
	bne	.LBB5_94
@ %bb.93:
	bl	__cxa_begin_catch
	ldr	r1, [r0, #4]
	ldr	r0, .LCPI5_409
.LPC5_87:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_105
.LBB5_94:
	cmp	r5, #7
	bne	.LBB5_96
@ %bb.95:
	bl	__cxa_begin_catch
	mov	r1, r0
	cmp	r0, #0
	ldr	r0, .LCPI5_410
	movwne	r1, #1
.LPC5_88:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_105
.LBB5_96:
	cmp	r5, #6
	bne	.LBB5_98
@ %bb.97:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI5_411
.LPC5_89:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_105
.LBB5_98:
	cmp	r5, #5
	bne	.LBB5_100
@ %bb.99:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI5_412
.LPC5_90:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_105
.LBB5_100:
	cmp	r5, #4
	bne	.LBB5_102
@ %bb.101:
	bl	__cxa_begin_catch
	ldrd	r2, r3, [r0]
	ldr	r0, .LCPI5_413
.LPC5_91:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_105
.LBB5_102:
	bl	__cxa_begin_catch
	cmp	r5, #3
	bne	.LBB5_104
@ %bb.103:
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	blx	r1
	mov	r1, r0
	ldr	r0, .LCPI5_414
.LPC5_92:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_105
.LBB5_104:
	ldr	r0, .LCPI5_415
.LPC5_93:
	add	r0, pc, r0
	bl	printf
.LBB5_105:
	bl	__cxa_end_catch
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI5_416
	ldr	r1, .LCPI5_417
.LPC5_94:
	add	r0, pc, r0
.LPC5_95:
	add	r1, pc, r1
	bl	printf
	ldr	r0, .LCPI5_418
	ldr	r1, .LCPI5_419
.LPC5_96:
	add	r0, pc, r0
.LPC5_97:
	add	r1, pc, r1
	bl	printf
	mov	r0, #4
	bl	__cxa_allocate_exception
	ldr	r1, .LCPI5_420
.LPC5_98:
	add	r1, pc, r1
	str	r1, [r0]
.Ltmp44:
	ldr	r1, .LCPI5_421
	mov	r2, #0
.LPC5_99:
	ldr	r1, [pc, r1]
	bl	__cxa_throw
.Ltmp45:
@ %bb.106:
.LBB5_107:
.Ltmp46:
	mov	r4, r0
	ldr	r0, .LCPI5_422
	mov	r5, r1
	ldr	r1, .LCPI5_423
.LPC5_101:
	add	r0, pc, r0
.LPC5_102:
	add	r1, pc, r1
	bl	printf
	mov	r0, r4
	cmp	r5, r9
	bne	.LBB5_109
@ %bb.108:
	bl	__cxa_begin_catch
	ldr	r1, [r0, #4]
	ldr	r0, .LCPI5_424
.LPC5_100:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_122
.LBB5_109:
	cmp	r5, #8
	bne	.LBB5_111
@ %bb.110:
	bl	__cxa_begin_catch
	ldr	r1, [r0, #4]
	ldr	r0, .LCPI5_425
.LPC5_103:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_122
.LBB5_111:
	cmp	r5, #7
	bne	.LBB5_113
@ %bb.112:
	bl	__cxa_begin_catch
	mov	r1, r0
	cmp	r0, #0
	ldr	r0, .LCPI5_426
	movwne	r1, #1
.LPC5_104:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_122
.LBB5_113:
	cmp	r5, #6
	bne	.LBB5_115
@ %bb.114:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI5_427
.LPC5_105:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_122
.LBB5_115:
	cmp	r5, #5
	bne	.LBB5_117
@ %bb.116:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI5_428
.LPC5_106:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_122
.LBB5_117:
	cmp	r5, #4
	bne	.LBB5_119
@ %bb.118:
	bl	__cxa_begin_catch
	ldrd	r2, r3, [r0]
	ldr	r0, .LCPI5_429
.LPC5_107:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_122
.LBB5_119:
	bl	__cxa_begin_catch
	cmp	r5, #3
	bne	.LBB5_121
@ %bb.120:
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	blx	r1
	mov	r1, r0
	ldr	r0, .LCPI5_430
.LPC5_108:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_122
.LBB5_121:
	ldr	r0, .LCPI5_431
.LPC5_109:
	add	r0, pc, r0
	bl	printf
.LBB5_122:
	bl	__cxa_end_catch
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI5_432
	ldr	r1, .LCPI5_433
.LPC5_110:
	add	r0, pc, r0
.LPC5_111:
	add	r1, pc, r1
	bl	printf
	ldr	r0, .LCPI5_434
	ldr	r1, .LCPI5_435
.LPC5_112:
	add	r0, pc, r0
.LPC5_113:
	add	r1, pc, r1
	bl	printf
	mov	r0, #4
	bl	__cxa_allocate_exception
	mov	r1, #0
	str	r1, [r0]
.Ltmp47:
	ldr	r1, .LCPI5_436
	mov	r2, #0
.LPC5_114:
	ldr	r1, [pc, r1]
	bl	__cxa_throw
.Ltmp48:
@ %bb.123:
.LBB5_124:
.Ltmp49:
	mov	r4, r0
	ldr	r0, .LCPI5_437
	mov	r5, r1
	ldr	r1, .LCPI5_438
.LPC5_116:
	add	r0, pc, r0
.LPC5_117:
	add	r1, pc, r1
	bl	printf
	mov	r0, r4
	cmp	r5, r9
	bne	.LBB5_126
@ %bb.125:
	bl	__cxa_begin_catch
	ldr	r1, [r0, #4]
	ldr	r0, .LCPI5_439
.LPC5_115:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_139
.LBB5_126:
	cmp	r5, #8
	bne	.LBB5_128
@ %bb.127:
	bl	__cxa_begin_catch
	ldr	r1, [r0, #4]
	ldr	r0, .LCPI5_440
.LPC5_118:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_139
.LBB5_128:
	cmp	r5, #7
	bne	.LBB5_130
@ %bb.129:
	bl	__cxa_begin_catch
	mov	r1, r0
	cmp	r0, #0
	ldr	r0, .LCPI5_441
	movwne	r1, #1
.LPC5_119:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_139
.LBB5_130:
	cmp	r5, #6
	bne	.LBB5_132
@ %bb.131:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI5_442
.LPC5_120:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_139
.LBB5_132:
	cmp	r5, #5
	bne	.LBB5_134
@ %bb.133:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI5_443
.LPC5_121:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_139
.LBB5_134:
	cmp	r5, #4
	bne	.LBB5_136
@ %bb.135:
	bl	__cxa_begin_catch
	ldrd	r2, r3, [r0]
	ldr	r0, .LCPI5_444
.LPC5_122:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_139
.LBB5_136:
	bl	__cxa_begin_catch
	cmp	r5, #3
	bne	.LBB5_138
@ %bb.137:
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	blx	r1
	mov	r1, r0
	ldr	r0, .LCPI5_445
.LPC5_123:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_139
.LBB5_138:
	ldr	r0, .LCPI5_446
.LPC5_124:
	add	r0, pc, r0
	bl	printf
.LBB5_139:
	bl	__cxa_end_catch
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI5_447
	ldr	r1, .LCPI5_448
.LPC5_125:
	add	r0, pc, r0
.LPC5_126:
	add	r1, pc, r1
	bl	printf
	ldr	r0, .LCPI5_449
	ldr	r1, .LCPI5_450
.LPC5_127:
	add	r0, pc, r0
.LPC5_128:
	add	r1, pc, r1
	bl	printf
	mov	r0, #4
	bl	__cxa_allocate_exception
	mov	r1, #5
	str	r1, [r0]
.Ltmp50:
	ldr	r1, .LCPI5_451
	mov	r2, #0
.LPC5_129:
	ldr	r1, [pc, r1]
	bl	__cxa_throw
.Ltmp51:
@ %bb.140:
.LBB5_141:
.Ltmp52:
	mov	r4, r0
	ldr	r0, .LCPI5_452
	mov	r5, r1
	ldr	r1, .LCPI5_453
.LPC5_131:
	add	r0, pc, r0
.LPC5_132:
	add	r1, pc, r1
	bl	printf
	mov	r0, r4
	cmp	r5, r9
	bne	.LBB5_143
@ %bb.142:
	bl	__cxa_begin_catch
	ldr	r1, [r0, #4]
	ldr	r0, .LCPI5_454
.LPC5_130:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_156
.LBB5_143:
	cmp	r5, #8
	bne	.LBB5_145
@ %bb.144:
	bl	__cxa_begin_catch
	ldr	r1, [r0, #4]
	ldr	r0, .LCPI5_455
.LPC5_133:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_156
.LBB5_145:
	cmp	r5, #7
	bne	.LBB5_147
@ %bb.146:
	bl	__cxa_begin_catch
	mov	r1, r0
	cmp	r0, #0
	ldr	r0, .LCPI5_456
	movwne	r1, #1
.LPC5_134:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_156
.LBB5_147:
	cmp	r5, #6
	bne	.LBB5_149
@ %bb.148:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI5_457
.LPC5_135:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_156
.LBB5_149:
	cmp	r5, #5
	bne	.LBB5_151
@ %bb.150:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI5_458
.LPC5_136:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_156
.LBB5_151:
	cmp	r5, #4
	bne	.LBB5_153
@ %bb.152:
	bl	__cxa_begin_catch
	ldrd	r2, r3, [r0]
	ldr	r0, .LCPI5_459
.LPC5_137:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_156
.LBB5_153:
	bl	__cxa_begin_catch
	cmp	r5, #3
	bne	.LBB5_155
@ %bb.154:
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	blx	r1
	mov	r1, r0
	ldr	r0, .LCPI5_460
.LPC5_138:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_156
.LBB5_155:
	ldr	r0, .LCPI5_461
.LPC5_139:
	add	r0, pc, r0
	bl	printf
.LBB5_156:
	bl	__cxa_end_catch
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI5_462
	ldr	r1, .LCPI5_463
.LPC5_140:
	add	r0, pc, r0
.LPC5_141:
	add	r1, pc, r1
	bl	printf
	ldr	r0, .LCPI5_464
	ldr	r1, .LCPI5_465
.LPC5_142:
	add	r0, pc, r0
.LPC5_143:
	add	r1, pc, r1
	bl	printf
	mov	r0, #4
	bl	__cxa_allocate_exception
	mov	r1, #5
	str	r1, [r0]
.Ltmp53:
	ldr	r1, .LCPI5_466
	mov	r2, #0
.LPC5_144:
	add	r1, pc, r1
	bl	__cxa_throw
.Ltmp54:
@ %bb.157:
.LBB5_158:
.Ltmp55:
	mov	r4, r0
	ldr	r0, .LCPI5_467
	mov	r5, r1
	ldr	r1, .LCPI5_468
.LPC5_146:
	add	r0, pc, r0
.LPC5_147:
	add	r1, pc, r1
	bl	printf
	mov	r0, r4
	cmp	r5, r9
	bne	.LBB5_160
@ %bb.159:
	bl	__cxa_begin_catch
	ldr	r1, [r0, #4]
	ldr	r0, .LCPI5_469
.LPC5_145:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_173
.LBB5_160:
	cmp	r5, #8
	bne	.LBB5_162
@ %bb.161:
	bl	__cxa_begin_catch
	ldr	r1, [r0, #4]
	ldr	r0, .LCPI5_470
.LPC5_148:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_173
.LBB5_162:
	cmp	r5, #7
	bne	.LBB5_164
@ %bb.163:
	bl	__cxa_begin_catch
	mov	r1, r0
	cmp	r0, #0
	ldr	r0, .LCPI5_471
	movwne	r1, #1
.LPC5_149:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_173
.LBB5_164:
	cmp	r5, #6
	bne	.LBB5_166
@ %bb.165:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI5_472
.LPC5_150:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_173
.LBB5_166:
	cmp	r5, #5
	bne	.LBB5_168
@ %bb.167:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI5_473
.LPC5_151:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_173
.LBB5_168:
	cmp	r5, #4
	bne	.LBB5_170
@ %bb.169:
	bl	__cxa_begin_catch
	ldrd	r2, r3, [r0]
	ldr	r0, .LCPI5_474
.LPC5_152:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_173
.LBB5_170:
	bl	__cxa_begin_catch
	cmp	r5, #3
	bne	.LBB5_172
@ %bb.171:
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	blx	r1
	mov	r1, r0
	ldr	r0, .LCPI5_475
.LPC5_153:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_173
.LBB5_172:
	ldr	r0, .LCPI5_476
.LPC5_154:
	add	r0, pc, r0
	bl	printf
.LBB5_173:
	bl	__cxa_end_catch
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI5_477
	ldr	r1, .LCPI5_478
.LPC5_155:
	add	r0, pc, r0
.LPC5_156:
	add	r1, pc, r1
	bl	printf
	ldr	r0, .LCPI5_479
	ldr	r1, .LCPI5_480
.LPC5_157:
	add	r0, pc, r0
.LPC5_158:
	add	r1, pc, r1
	bl	printf
	mov	r0, #1
	bl	__cxa_allocate_exception
.Ltmp56:
	ldr	r1, .LCPI5_481
	mov	r2, #0
.LPC5_159:
	add	r1, pc, r1
	bl	__cxa_throw
.Ltmp57:
@ %bb.174:
.LBB5_175:
.Ltmp58:
	mov	r4, r0
	ldr	r0, .LCPI5_482
	mov	r5, r1
	ldr	r1, .LCPI5_483
.LPC5_161:
	add	r0, pc, r0
.LPC5_162:
	add	r1, pc, r1
	bl	printf
	mov	r0, r4
	cmp	r5, r9
	bne	.LBB5_177
@ %bb.176:
	bl	__cxa_begin_catch
	ldr	r1, [r0, #4]
	ldr	r0, .LCPI5_484
.LPC5_160:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_196
.LBB5_177:
	cmp	r5, #8
	bne	.LBB5_179
@ %bb.178:
	bl	__cxa_begin_catch
	ldr	r1, [r0, #4]
	ldr	r0, .LCPI5_485
.LPC5_163:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_196
.LBB5_179:
	cmp	r5, #7
	bne	.LBB5_181
@ %bb.180:
	bl	__cxa_begin_catch
	mov	r1, r0
	cmp	r0, #0
	ldr	r0, .LCPI5_486
	movwne	r1, #1
.LPC5_164:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_196
.LBB5_181:
	cmp	r5, #6
	bne	.LBB5_183
@ %bb.182:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI5_487
.LPC5_165:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_196
.LBB5_183:
	cmp	r5, #5
	bne	.LBB5_186
@ %bb.184:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI5_488
.LPC5_166:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_196
	.p2align	2
@ %bb.185:
.LCPI5_322:
	.long	.L.str.4-(.LPC5_0+8)
	.p2align	2
.LBB5_186:
	cmp	r5, #4
	bne	.LBB5_191
@ %bb.187:
	bl	__cxa_begin_catch
	ldrd	r2, r3, [r0]
	ldr	r0, .LCPI5_489
.LPC5_167:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_196
	.p2align	2
@ %bb.188:
.LCPI5_323:
	.long	.L.str.40-(.LPC5_1+8)
	.p2align	2
@ %bb.189:
.LCPI5_324:
	.long	.L.str.5-(.LPC5_2+8)
	.p2align	2
@ %bb.190:
.LCPI5_325:
	.long	.L.str.48-(.LPC5_3+8)
	.p2align	2
.LBB5_191:
	bl	__cxa_begin_catch
	cmp	r5, #3
	bne	.LBB5_195
@ %bb.192:
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	blx	r1
	mov	r1, r0
	ldr	r0, .LCPI5_490
.LPC5_168:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_196
	.p2align	2
@ %bb.193:
.LCPI5_326:
	.long	.L.str.47-(.LPC5_4+8)
	.p2align	2
@ %bb.194:
.LCPI5_327:
	.long	.L.str.46-(.LPC5_5+8)
	.p2align	2
.LBB5_195:
	ldr	r0, .LCPI5_491
.LPC5_169:
	add	r0, pc, r0
	bl	printf
.LBB5_196:
	bl	__cxa_end_catch
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI5_492
	ldr	r1, .LCPI5_493
.LPC5_170:
	add	r0, pc, r0
.LPC5_171:
	add	r1, pc, r1
	bl	printf
.Ltmp59:
	mov	r0, #5
	bl	_Z4deepi
.Ltmp60:
	b	.LBB5_230
.LBB5_197:
.Ltmp61:
	cmp	r1, r9
	bne	.LBB5_201
@ %bb.198:
	bl	__cxa_begin_catch
	ldr	r1, [r0, #4]
	ldr	r0, .LCPI5_494
.LPC5_172:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_229
	.p2align	2
@ %bb.199:
.LCPI5_328:
	.long	.L.str.45-(.LPC5_6+8)
	.p2align	2
@ %bb.200:
.LCPI5_329:
	.long	.L.str.44-(.LPC5_7+8)
	.p2align	2
.LBB5_201:
	cmp	r1, #8
	bne	.LBB5_204
@ %bb.202:
	bl	__cxa_begin_catch
	ldr	r1, [r0, #4]
	ldr	r0, .LCPI5_495
.LPC5_173:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_229
	.p2align	2
@ %bb.203:
.LCPI5_330:
	.long	.L.str.43-(.LPC5_8+8)
	.p2align	2
.LBB5_204:
	cmp	r1, #7
	bne	.LBB5_207
@ %bb.205:
	bl	__cxa_begin_catch
	mov	r1, r0
	cmp	r0, #0
	ldr	r0, .LCPI5_496
	movwne	r1, #1
.LPC5_174:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_229
	.p2align	2
@ %bb.206:
.LCPI5_331:
	.long	.L.str.42-(.LPC5_9+8)
	.p2align	2
.LBB5_207:
	cmp	r1, #6
	bne	.LBB5_212
@ %bb.208:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI5_497
.LPC5_175:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_229
	.p2align	2
@ %bb.209:
.LCPI5_332:
	.long	.L.str.41-(.LPC5_10+8)
	.p2align	2
@ %bb.210:
.LCPI5_333:
	.long	.L.str.40-(.LPC5_11+8)
	.p2align	2
@ %bb.211:
.LCPI5_334:
	.long	.L.str.6-(.LPC5_12+8)
	.p2align	2
.LBB5_212:
	cmp	r1, #5
	bne	.LBB5_217
@ %bb.213:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI5_498
.LPC5_176:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_229
	.p2align	2
@ %bb.214:
.LCPI5_335:
	.long	.L.str.36-(.LPC5_13+8)
	.p2align	2
@ %bb.215:
.LCPI5_336:
	.long	.L.str.50-(.LPC5_14+8)
	.p2align	2
@ %bb.216:
.LCPI5_337:
	.long	_ZTV1C-(.LPC5_15+8)
	.p2align	2
.LBB5_217:
	cmp	r1, #4
	bne	.LBB5_221
@ %bb.218:
	bl	__cxa_begin_catch
	ldrd	r2, r3, [r0]
	ldr	r0, .LCPI5_499
.LPC5_177:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_229
	.p2align	2
@ %bb.219:
.LCPI5_338:
	.long	_ZTI1C-(.LPC5_16+8)
	.p2align	2
@ %bb.220:
.LCPI5_339:
	.long	_ZN1CD2Ev-(.LPC5_17+8)
	.p2align	2
.LBB5_221:
	mov	r4, r1
	bl	__cxa_begin_catch
	cmp	r4, #3
	bne	.LBB5_228
@ %bb.222:
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	blx	r1
	mov	r1, r0
	ldr	r0, .LCPI5_500
.LPC5_178:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_229
	.p2align	2
@ %bb.223:
.LCPI5_340:
	.long	.L.str.37-(.LPC5_19+8)
	.p2align	2
@ %bb.224:
.LCPI5_341:
	.long	.L.str.50-(.LPC5_20+8)
	.p2align	2
@ %bb.225:
.LCPI5_342:
	.long	.L.str.48-(.LPC5_18+8)
	.p2align	2
@ %bb.226:
.LCPI5_343:
	.long	.L.str.47-(.LPC5_21+8)
	.p2align	2
@ %bb.227:
.LCPI5_344:
	.long	.L.str.46-(.LPC5_22+8)
	.p2align	2
.LBB5_228:
	ldr	r0, .LCPI5_501
.LPC5_179:
	add	r0, pc, r0
	bl	printf
.LBB5_229:
	bl	__cxa_end_catch
.LBB5_230:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI5_502
	ldr	r1, .LCPI5_503
.LPC5_180:
	add	r0, pc, r0
.LPC5_181:
	add	r1, pc, r1
	bl	printf
	ldr	r4, .LCPI5_504
	ldr	r1, .LCPI5_505
.LPC5_182:
	add	r4, pc, r4
.LPC5_183:
	add	r1, pc, r1
	mov	r0, r4
	bl	printf
	ldr	r1, .LCPI5_506
	mov	r0, r4
.LPC5_184:
	add	r1, pc, r1
	bl	printf
	mov	r0, #8
	bl	__cxa_allocate_exception
	movw	r1, #0
	mov	r2, #0
	movt	r1, #16376
	str	r2, [r0]
	str	r1, [r0, #4]
.Ltmp62:
	ldr	r1, .LCPI5_507
.LPC5_185:
	ldr	r1, [pc, r1]
	bl	__cxa_throw
.Ltmp63:
@ %bb.231:
	.p2align	2
@ %bb.232:
.LCPI5_345:
	.long	.L.str.45-(.LPC5_23+8)
	.p2align	2
@ %bb.233:
.LCPI5_346:
	.long	.L.str.44-(.LPC5_24+8)
	.p2align	2
@ %bb.234:
.LCPI5_347:
	.long	.L.str.43-(.LPC5_25+8)
	.p2align	2
.LBB5_235:
.Ltmp64:
	ldr	r6, .LCPI5_508
	mov	r5, r1
	ldr	r1, .LCPI5_509
	mov	r4, r0
.LPC5_187:
	add	r6, pc, r6
.LPC5_188:
	add	r1, pc, r1
	mov	r0, r6
	bl	printf
	ldr	r1, .LCPI5_510
	mov	r0, r6
.LPC5_189:
	add	r1, pc, r1
	bl	printf
	mov	r0, r4
	cmp	r5, r9
	bne	.LBB5_238
@ %bb.236:
	bl	__cxa_begin_catch
	ldr	r1, [r0, #4]
	ldr	r0, .LCPI5_511
.LPC5_186:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_265
	.p2align	2
@ %bb.237:
.LCPI5_348:
	.long	.L.str.42-(.LPC5_26+8)
	.p2align	2
.LBB5_238:
	cmp	r5, #8
	bne	.LBB5_243
@ %bb.239:
	bl	__cxa_begin_catch
	ldr	r1, [r0, #4]
	ldr	r0, .LCPI5_512
.LPC5_190:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_265
	.p2align	2
@ %bb.240:
.LCPI5_349:
	.long	.L.str.41-(.LPC5_27+8)
	.p2align	2
@ %bb.241:
.LCPI5_350:
	.long	.L.str.40-(.LPC5_28+8)
	.p2align	2
@ %bb.242:
.LCPI5_351:
	.long	.L.str.7-(.LPC5_29+8)
	.p2align	2
.LBB5_243:
	cmp	r5, #7
	bne	.LBB5_248
@ %bb.244:
	bl	__cxa_begin_catch
	mov	r1, r0
	cmp	r0, #0
	ldr	r0, .LCPI5_513
	movwne	r1, #1
.LPC5_191:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_265
	.p2align	2
@ %bb.245:
.LCPI5_352:
	.long	.L.str.36-(.LPC5_30+8)
	.p2align	2
@ %bb.246:
.LCPI5_353:
	.long	.L.str.50-(.LPC5_31+8)
	.p2align	2
@ %bb.247:
.LCPI5_354:
	.long	_ZTV1D-(.LPC5_32+8)
	.p2align	2
.LBB5_248:
	cmp	r5, #6
	bne	.LBB5_250
@ %bb.249:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI5_514
.LPC5_192:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_265
.LBB5_250:
	cmp	r5, #5
	bne	.LBB5_256
@ %bb.251:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI5_515
.LPC5_193:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_265
	.p2align	2
@ %bb.252:
.LCPI5_355:
	.long	_ZTI1D-(.LPC5_33+8)
	.p2align	2
@ %bb.253:
.LCPI5_356:
	.long	_ZN1DD1Ev-(.LPC5_34+8)
	.p2align	2
@ %bb.254:
.LCPI5_357:
	.long	.L.str.37-(.LPC5_36+8)
	.p2align	2
@ %bb.255:
.LCPI5_358:
	.long	.L.str.50-(.LPC5_37+8)
	.p2align	2
.LBB5_256:
	cmp	r5, #4
	bne	.LBB5_259
@ %bb.257:
	bl	__cxa_begin_catch
	ldrd	r2, r3, [r0]
	ldr	r0, .LCPI5_516
.LPC5_194:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_265
	.p2align	2
@ %bb.258:
.LCPI5_359:
	.long	.L.str.48-(.LPC5_35+8)
	.p2align	2
.LBB5_259:
	bl	__cxa_begin_catch
	cmp	r5, #3
	bne	.LBB5_264
@ %bb.260:
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	blx	r1
	mov	r1, r0
	ldr	r0, .LCPI5_517
.LPC5_195:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_265
	.p2align	2
@ %bb.261:
.LCPI5_360:
	.long	.L.str.47-(.LPC5_38+8)
	.p2align	2
@ %bb.262:
.LCPI5_361:
	.long	.L.str.46-(.LPC5_39+8)
	.p2align	2
@ %bb.263:
.LCPI5_362:
	.long	.L.str.45-(.LPC5_40+8)
	.p2align	2
.LBB5_264:
	ldr	r0, .LCPI5_518
.LPC5_196:
	add	r0, pc, r0
	bl	printf
.LBB5_265:
	bl	__cxa_end_catch
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI5_519
	ldr	r1, .LCPI5_520
.LPC5_197:
	add	r0, pc, r0
.LPC5_198:
	add	r1, pc, r1
	bl	printf
	mov	r0, #8
	bl	__cxa_allocate_exception
	mov	r5, r0
.Ltmp65:
	ldr	r1, .LCPI5_521
.LPC5_199:
	add	r1, pc, r1
	bl	_ZNSt13runtime_errorC1EPKc
.Ltmp66:
@ %bb.266:
.Ltmp68:
	ldr	r1, .LCPI5_522
	mov	r0, r5
.LPC5_200:
	ldr	r1, [pc, r1]
	ldr	r2, .LCPI5_523
.LPC5_201:
	ldr	r2, [pc, r2]
	bl	__cxa_throw
.Ltmp69:
@ %bb.267:
	.p2align	2
@ %bb.268:
.LCPI5_363:
	.long	.L.str.44-(.LPC5_41+8)
	.p2align	2
@ %bb.269:
.LCPI5_364:
	.long	.L.str.43-(.LPC5_42+8)
	.p2align	2
.LBB5_270:
.Ltmp70:
	mov	r4, r1
	cmp	r4, r9
	beq	.LBB5_300
.LBB5_271:
	cmp	r4, #8
	bne	.LBB5_273
@ %bb.272:
	bl	__cxa_begin_catch
	ldr	r1, [r0, #4]
	ldr	r0, .LCPI5_524
.LPC5_203:
	add	r0, pc, r0
	b	.LBB5_301
.LBB5_273:
	cmp	r4, #7
	bne	.LBB5_277
@ %bb.274:
	bl	__cxa_begin_catch
	mov	r1, r0
	cmp	r0, #0
	ldr	r0, .LCPI5_525
	movwne	r1, #1
.LPC5_204:
	add	r0, pc, r0
	b	.LBB5_301
	.p2align	2
@ %bb.275:
.LCPI5_365:
	.long	.L.str.42-(.LPC5_43+8)
	.p2align	2
@ %bb.276:
.LCPI5_366:
	.long	.L.str.41-(.LPC5_44+8)
	.p2align	2
.LBB5_277:
	cmp	r4, #6
	bne	.LBB5_283
@ %bb.278:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI5_526
.LPC5_205:
	add	r0, pc, r0
	b	.LBB5_301
	.p2align	2
@ %bb.279:
.LCPI5_367:
	.long	.L.str.40-(.LPC5_45+8)
	.p2align	2
@ %bb.280:
.LCPI5_368:
	.long	.L.str.8-(.LPC5_46+8)
	.p2align	2
@ %bb.281:
.LCPI5_369:
	.long	.L.str.36-(.LPC5_47+8)
	.p2align	2
@ %bb.282:
.LCPI5_370:
	.long	.L.str.50-(.LPC5_48+8)
	.p2align	2
.LBB5_283:
	cmp	r4, #5
	bne	.LBB5_288
@ %bb.284:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI5_527
.LPC5_206:
	add	r0, pc, r0
	b	.LBB5_301
	.p2align	2
@ %bb.285:
.LCPI5_371:
	.long	_ZTV1P-(.LPC5_49+8)
	.p2align	2
@ %bb.286:
.LCPI5_372:
	.long	_ZTI1P-(.LPC5_50+8)
	.p2align	2
@ %bb.287:
.LCPI5_373:
	.long	_ZN1AD2Ev-(.LPC5_51+8)
	.p2align	2
.LBB5_288:
	cmp	r4, #4
	bne	.LBB5_292
@ %bb.289:
	bl	__cxa_begin_catch
	ldrd	r2, r3, [r0]
	ldr	r0, .LCPI5_528
.LPC5_207:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_302
	.p2align	2
@ %bb.290:
.LCPI5_374:
	.long	.L.str.37-(.LPC5_53+8)
	.p2align	2
@ %bb.291:
.LCPI5_375:
	.long	.L.str.50-(.LPC5_54+8)
	.p2align	2
.LBB5_292:
	bl	__cxa_begin_catch
	cmp	r4, #3
	bne	.LBB5_295
@ %bb.293:
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	blx	r1
	mov	r1, r0
	ldr	r0, .LCPI5_529
.LPC5_208:
	add	r0, pc, r0
	b	.LBB5_301
	.p2align	2
@ %bb.294:
.LCPI5_376:
	.long	.L.str.48-(.LPC5_52+8)
	.p2align	2
.LBB5_295:
	ldr	r0, .LCPI5_530
.LPC5_209:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_302
	.p2align	2
@ %bb.296:
.LCPI5_377:
	.long	.L.str.47-(.LPC5_55+8)
	.p2align	2
@ %bb.297:
.LCPI5_378:
	.long	.L.str.46-(.LPC5_56+8)
	.p2align	2
@ %bb.298:
.LCPI5_379:
	.long	.L.str.45-(.LPC5_57+8)
	.p2align	2
.LBB5_299:
.Ltmp67:
	mov	r6, r0
	mov	r0, r5
	mov	r4, r1
	bl	__cxa_free_exception
	mov	r0, r6
	cmp	r4, r9
	bne	.LBB5_271
.LBB5_300:
	bl	__cxa_begin_catch
	ldr	r1, [r0, #4]
	ldr	r0, .LCPI5_531
.LPC5_202:
	add	r0, pc, r0
.LBB5_301:
	bl	printf
.LBB5_302:
	bl	__cxa_end_catch
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI5_532
	ldr	r1, .LCPI5_533
.LPC5_210:
	add	r0, pc, r0
.LPC5_211:
	add	r1, pc, r1
	bl	printf
	mov	r0, #4
	bl	__cxa_allocate_exception
	mov	r1, #9
	str	r1, [r0]
.Ltmp71:
	ldr	r1, .LCPI5_534
	mov	r2, #0
.LPC5_212:
	ldr	r1, [pc, r1]
	bl	__cxa_throw
.Ltmp72:
@ %bb.303:
	.p2align	2
@ %bb.304:
.LCPI5_380:
	.long	.L.str.44-(.LPC5_58+8)
	.p2align	2
@ %bb.305:
.LCPI5_381:
	.long	.L.str.43-(.LPC5_59+8)
	.p2align	2
.LBB5_306:
.Ltmp73:
	mov	r5, r1
	mov	r4, r0
.Ltmp74:
	add	r0, sp, #24
	bl	_ZN4DtorD2Ev
.Ltmp75:
@ %bb.307:
	mov	r0, r4
	cmp	r5, r9
	bne	.LBB5_311
@ %bb.308:
	bl	__cxa_begin_catch
	ldr	r1, [r0, #4]
	ldr	r0, .LCPI5_535
.LPC5_213:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_339
	.p2align	2
@ %bb.309:
.LCPI5_382:
	.long	.L.str.42-(.LPC5_60+8)
	.p2align	2
@ %bb.310:
.LCPI5_383:
	.long	.L.str.41-(.LPC5_61+8)
	.p2align	2
.LBB5_311:
	cmp	r5, #8
	bne	.LBB5_317
@ %bb.312:
	bl	__cxa_begin_catch
	ldr	r1, [r0, #4]
	ldr	r0, .LCPI5_536
.LPC5_214:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_339
	.p2align	2
@ %bb.313:
.LCPI5_384:
	.long	.L.str.40-(.LPC5_62+8)
	.p2align	2
@ %bb.314:
.LCPI5_385:
	.long	.L.str.9-(.LPC5_63+8)
	.p2align	2
@ %bb.315:
.LCPI5_386:
	.long	.L.str.36-(.LPC5_64+8)
	.p2align	2
@ %bb.316:
.LCPI5_387:
	.long	.L.str.50-(.LPC5_65+8)
	.p2align	2
.LBB5_317:
	cmp	r5, #7
	bne	.LBB5_320
@ %bb.318:
	bl	__cxa_begin_catch
	mov	r1, r0
	cmp	r0, #0
	ldr	r0, .LCPI5_537
	movwne	r1, #1
.LPC5_215:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_339
	.p2align	2
@ %bb.319:
.LCPI5_388:
	.long	_ZTV3Amb-(.LPC5_66+8)
	.p2align	2
.LBB5_320:
	cmp	r5, #6
	bne	.LBB5_326
@ %bb.321:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI5_538
.LPC5_216:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_339
	.p2align	2
@ %bb.322:
.LCPI5_389:
	.long	_ZTI3Amb-(.LPC5_67+8)
	.p2align	2
@ %bb.323:
.LCPI5_390:
	.long	_ZN3AmbD2Ev-(.LPC5_68+8)
	.p2align	2
@ %bb.324:
.LCPI5_391:
	.long	.L.str.37-(.LPC5_70+8)
	.p2align	2
@ %bb.325:
.LCPI5_392:
	.long	.L.str.50-(.LPC5_71+8)
	.p2align	2
.LBB5_326:
	cmp	r5, #5
	bne	.LBB5_329
@ %bb.327:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI5_539
.LPC5_217:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_339
	.p2align	2
@ %bb.328:
.LCPI5_393:
	.long	.L.str.48-(.LPC5_69+8)
	.p2align	2
.LBB5_329:
	cmp	r5, #4
	bne	.LBB5_332
@ %bb.330:
	bl	__cxa_begin_catch
	ldrd	r2, r3, [r0]
	ldr	r0, .LCPI5_540
.LPC5_218:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_339
	.p2align	2
@ %bb.331:
.LCPI5_394:
	.long	.L.str.47-(.LPC5_72+8)
	.p2align	2
.LBB5_332:
	bl	__cxa_begin_catch
	cmp	r5, #3
	bne	.LBB5_338
@ %bb.333:
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	blx	r1
	mov	r1, r0
	ldr	r0, .LCPI5_219
.LPC5_219:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_339
	.p2align	2
@ %bb.334:
.LCPI5_395:
	.long	.L.str.46-(.LPC5_73+8)
	.p2align	2
@ %bb.335:
.LCPI5_396:
	.long	.L.str.45-(.LPC5_74+8)
	.p2align	2
@ %bb.336:
.LCPI5_397:
	.long	.L.str.44-(.LPC5_75+8)
	.p2align	2
@ %bb.337:
.LCPI5_398:
	.long	.L.str.43-(.LPC5_76+8)
	.p2align	2
.LBB5_338:
	ldr	r0, .LCPI5_220
.LPC5_220:
	add	r0, pc, r0
	bl	printf
.LBB5_339:
	bl	__cxa_end_catch
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI5_221
	ldr	r1, .LCPI5_222
.LPC5_221:
	add	r0, pc, r0
.LPC5_222:
	add	r1, pc, r1
	bl	printf
	mov	r0, #4
	bl	__cxa_allocate_exception
	mov	r1, #8
	str	r1, [r0]
.Ltmp77:
	ldr	r1, .LCPI5_223
	mov	r2, #0
.LPC5_223:
	ldr	r1, [pc, r1]
	bl	__cxa_throw
.Ltmp78:
	b	.LBB5_342
.LBB5_340:
.Ltmp79:
	cmp	r1, #5
	bne	.LBB5_343
@ %bb.341:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	add	r1, r1, #1
	str	r1, [r0]
	ldr	r0, .LCPI5_224
	ldr	r1, .LCPI5_225
.LPC5_224:
	add	r0, pc, r0
.LPC5_225:
	add	r1, pc, r1
	bl	printf
.Ltmp80:
	bl	__cxa_rethrow
.Ltmp81:
.LBB5_342:
.LBB5_343:
	mov	r4, r0
	b	.LBB5_352
	.p2align	2
@ %bb.344:
.LCPI5_399:
	.long	.L.str.42-(.LPC5_77+8)
	.p2align	2
@ %bb.345:
.LCPI5_400:
	.long	.L.str.41-(.LPC5_78+8)
	.p2align	2
@ %bb.346:
.LCPI5_401:
	.long	.L.str.40-(.LPC5_79+8)
	.p2align	2
@ %bb.347:
.LCPI5_402:
	.long	.L.str.10-(.LPC5_80+8)
	.p2align	2
@ %bb.348:
.LCPI5_403:
	.long	.L.str.36-(.LPC5_81+8)
	.p2align	2
@ %bb.349:
.LCPI5_404:
	.long	.L.str.50-(.LPC5_82+8)
	.p2align	2
@ %bb.350:
.LCPI5_405:
	.long	_ZTIP1C-(.LPC5_83+8)
	.p2align	2
.LBB5_351:
.Ltmp82:
	mov	r4, r0
	ldr	r0, .LCPI5_226
	mov	r5, r1
	ldr	r1, .LCPI5_227
.LPC5_226:
	add	r0, pc, r0
.LPC5_227:
	add	r1, pc, r1
	bl	printf
	bl	__cxa_end_catch
	mov	r1, r5
.LBB5_352:
	mov	r6, #5
	mov	r0, r4
	cmp	r1, r9
	bne	.LBB5_356
@ %bb.353:
	bl	__cxa_begin_catch
	ldr	r1, [r0, #4]
	ldr	r0, .LCPI5_228
.LPC5_228:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_387
	.p2align	2
@ %bb.354:
.LCPI5_406:
	.long	.L.str.37-(.LPC5_85+8)
	.p2align	2
@ %bb.355:
.LCPI5_407:
	.long	.L.str.50-(.LPC5_86+8)
	.p2align	2
.LBB5_356:
	cmp	r1, #8
	bne	.LBB5_359
@ %bb.357:
	bl	__cxa_begin_catch
	ldr	r1, [r0, #4]
	ldr	r0, .LCPI5_229
.LPC5_229:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_387
	.p2align	2
@ %bb.358:
.LCPI5_408:
	.long	.L.str.48-(.LPC5_84+8)
	.p2align	2
.LBB5_359:
	cmp	r1, #7
	bne	.LBB5_362
@ %bb.360:
	bl	__cxa_begin_catch
	mov	r1, r0
	cmp	r0, #0
	ldr	r0, .LCPI5_230
	movwne	r1, #1
.LPC5_230:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_387
	.p2align	2
@ %bb.361:
.LCPI5_409:
	.long	.L.str.47-(.LPC5_87+8)
	.p2align	2
.LBB5_362:
	cmp	r1, #6
	bne	.LBB5_365
@ %bb.363:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI5_231
.LPC5_231:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_387
	.p2align	2
@ %bb.364:
.LCPI5_410:
	.long	.L.str.46-(.LPC5_88+8)
	.p2align	2
.LBB5_365:
	cmp	r1, r6
	bne	.LBB5_368
@ %bb.366:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI5_232
.LPC5_232:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_387
	.p2align	2
@ %bb.367:
.LCPI5_411:
	.long	.L.str.45-(.LPC5_89+8)
	.p2align	2
.LBB5_368:
	cmp	r1, #4
	bne	.LBB5_372
@ %bb.369:
	bl	__cxa_begin_catch
	ldrd	r2, r3, [r0]
	ldr	r0, .LCPI5_233
.LPC5_233:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_387
	.p2align	2
@ %bb.370:
.LCPI5_412:
	.long	.L.str.44-(.LPC5_90+8)
	.p2align	2
@ %bb.371:
.LCPI5_413:
	.long	.L.str.43-(.LPC5_91+8)
	.p2align	2
.LBB5_372:
	mov	r4, r1
	bl	__cxa_begin_catch
	cmp	r4, #3
	bne	.LBB5_386
@ %bb.373:
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	blx	r1
	mov	r1, r0
	ldr	r0, .LCPI5_234
.LPC5_234:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_387
	.p2align	2
@ %bb.374:
.LCPI5_414:
	.long	.L.str.42-(.LPC5_92+8)
	.p2align	2
@ %bb.375:
.LCPI5_415:
	.long	.L.str.41-(.LPC5_93+8)
	.p2align	2
@ %bb.376:
.LCPI5_416:
	.long	.L.str.40-(.LPC5_94+8)
	.p2align	2
@ %bb.377:
.LCPI5_417:
	.long	.L.str.11-(.LPC5_95+8)
	.p2align	2
@ %bb.378:
.LCPI5_418:
	.long	.L.str.36-(.LPC5_96+8)
	.p2align	2
@ %bb.379:
.LCPI5_419:
	.long	.L.str.50-(.LPC5_97+8)
	.p2align	2
@ %bb.380:
.LCPI5_420:
	.long	.L.str.51-(.LPC5_98+8)
	.p2align	2
@ %bb.381:
.LCPI5_421:
.Ltmp177:
	.long	_ZTIPKc(GOT_PREL)-((.LPC5_99+8)-.Ltmp177)
	.p2align	2
@ %bb.382:
.LCPI5_422:
	.long	.L.str.37-(.LPC5_101+8)
	.p2align	2
@ %bb.383:
.LCPI5_423:
	.long	.L.str.50-(.LPC5_102+8)
	.p2align	2
@ %bb.384:
.LCPI5_424:
	.long	.L.str.48-(.LPC5_100+8)
	.p2align	2
@ %bb.385:
.LCPI5_425:
	.long	.L.str.47-(.LPC5_103+8)
	.p2align	2
.LBB5_386:
	ldr	r0, .LCPI5_235
.LPC5_235:
	add	r0, pc, r0
	bl	printf
.LBB5_387:
	bl	__cxa_end_catch
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI5_236
	ldr	r1, .LCPI5_237
.LPC5_236:
	add	r0, pc, r0
.LPC5_237:
	add	r1, pc, r1
	bl	printf
	mov	r0, #4
	bl	__cxa_allocate_exception
	mov	r1, #1
	str	r1, [r0]
.Ltmp83:
	ldr	r1, .LCPI5_238
	mov	r2, #0
.LPC5_238:
	ldr	r1, [pc, r1]
	bl	__cxa_throw
.Ltmp84:
	b	.LBB5_392
.LBB5_388:
.Ltmp85:
	cmp	r1, r6
	bne	.LBB5_397
@ %bb.389:
	bl	__cxa_begin_catch
	mov	r0, #4
	bl	__cxa_allocate_exception
	mov	r1, #2
	str	r1, [r0]
.Ltmp86:
	ldr	r1, .LCPI5_239
	mov	r2, #0
.LPC5_239:
	ldr	r1, [pc, r1]
	bl	__cxa_throw
.Ltmp87:
	b	.LBB5_392
.LBB5_390:
.Ltmp88:
	cmp	r1, r6
	bne	.LBB5_396
@ %bb.391:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI5_240
.LPC5_240:
	add	r0, pc, r0
	bl	printf
	bl	__cxa_end_catch
	mov	r0, #8
	bl	__cxa_allocate_exception
	movw	r1, #0
	mov	r2, #0
	movt	r1, #16396
	str	r2, [r0]
	str	r1, [r0, #4]
.Ltmp89:
	ldr	r1, .LCPI5_241
.LPC5_241:
	ldr	r1, [pc, r1]
	bl	__cxa_throw
.Ltmp90:
.LBB5_392:
	.p2align	2
@ %bb.393:
.LCPI5_426:
	.long	.L.str.46-(.LPC5_104+8)
	.p2align	2
@ %bb.394:
.LCPI5_427:
	.long	.L.str.45-(.LPC5_105+8)
	.p2align	2
.LBB5_395:
.Ltmp91:
.LBB5_396:
	mov	r4, r1
	mov	r5, r0
	bl	__cxa_end_catch
	mov	r0, r5
	mov	r1, r4
.LBB5_397:
	cmp	r1, r9
	bne	.LBB5_400
@ %bb.398:
	bl	__cxa_begin_catch
	ldr	r1, [r0, #4]
	ldr	r0, .LCPI5_242
.LPC5_242:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_427
	.p2align	2
@ %bb.399:
.LCPI5_428:
	.long	.L.str.44-(.LPC5_106+8)
	.p2align	2
.LBB5_400:
	cmp	r1, #8
	bne	.LBB5_403
@ %bb.401:
	bl	__cxa_begin_catch
	ldr	r1, [r0, #4]
	ldr	r0, .LCPI5_243
.LPC5_243:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_427
	.p2align	2
@ %bb.402:
.LCPI5_429:
	.long	.L.str.43-(.LPC5_107+8)
	.p2align	2
.LBB5_403:
	cmp	r1, #7
	bne	.LBB5_407
@ %bb.404:
	bl	__cxa_begin_catch
	mov	r1, r0
	cmp	r0, #0
	ldr	r0, .LCPI5_244
	movwne	r1, #1
.LPC5_244:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_427
	.p2align	2
@ %bb.405:
.LCPI5_430:
	.long	.L.str.42-(.LPC5_108+8)
	.p2align	2
@ %bb.406:
.LCPI5_431:
	.long	.L.str.41-(.LPC5_109+8)
	.p2align	2
.LBB5_407:
	cmp	r1, #6
	bne	.LBB5_413
@ %bb.408:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI5_245
.LPC5_245:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_427
	.p2align	2
@ %bb.409:
.LCPI5_432:
	.long	.L.str.40-(.LPC5_110+8)
	.p2align	2
@ %bb.410:
.LCPI5_433:
	.long	.L.str.12-(.LPC5_111+8)
	.p2align	2
@ %bb.411:
.LCPI5_434:
	.long	.L.str.36-(.LPC5_112+8)
	.p2align	2
@ %bb.412:
.LCPI5_435:
	.long	.L.str.50-(.LPC5_113+8)
	.p2align	2
.LBB5_413:
	cmp	r1, r6
	bne	.LBB5_416
@ %bb.414:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI5_246
.LPC5_246:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_427
	.p2align	2
@ %bb.415:
.LCPI5_436:
.Ltmp178:
	.long	_ZTIDn(GOT_PREL)-((.LPC5_114+8)-.Ltmp178)
	.p2align	2
.LBB5_416:
	cmp	r1, #4
	bne	.LBB5_421
@ %bb.417:
	bl	__cxa_begin_catch
	ldrd	r2, r3, [r0]
	ldr	r0, .LCPI5_247
.LPC5_247:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_427
	.p2align	2
@ %bb.418:
.LCPI5_437:
	.long	.L.str.37-(.LPC5_116+8)
	.p2align	2
@ %bb.419:
.LCPI5_438:
	.long	.L.str.50-(.LPC5_117+8)
	.p2align	2
@ %bb.420:
.LCPI5_439:
	.long	.L.str.48-(.LPC5_115+8)
	.p2align	2
.LBB5_421:
	mov	r4, r1
	bl	__cxa_begin_catch
	cmp	r4, #3
	bne	.LBB5_426
@ %bb.422:
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	blx	r1
	mov	r1, r0
	ldr	r0, .LCPI5_248
.LPC5_248:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_427
	.p2align	2
@ %bb.423:
.LCPI5_440:
	.long	.L.str.47-(.LPC5_118+8)
	.p2align	2
@ %bb.424:
.LCPI5_441:
	.long	.L.str.46-(.LPC5_119+8)
	.p2align	2
@ %bb.425:
.LCPI5_442:
	.long	.L.str.45-(.LPC5_120+8)
	.p2align	2
.LBB5_426:
	ldr	r0, .LCPI5_249
.LPC5_249:
	add	r0, pc, r0
	bl	printf
.LBB5_427:
	bl	__cxa_end_catch
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI5_250
	ldr	r1, .LCPI5_251
.LPC5_250:
	add	r0, pc, r0
.LPC5_251:
	add	r1, pc, r1
	bl	printf
.Ltmp92:
	mvn	r0, #-1073741824
	bl	_Znwj
.Ltmp93:
	b	.LBB5_466
.LBB5_428:
.Ltmp94:
	cmp	r1, #10
	bne	.LBB5_435
@ %bb.429:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	blx	r1
	mov	r1, r0
	ldr	r0, .LCPI5_252
.LPC5_252:
	add	r0, pc, r0
	bl	printf
.Ltmp95:
	bl	__cxa_rethrow
.Ltmp96:
@ %bb.430:
	.p2align	2
@ %bb.431:
.LCPI5_443:
	.long	.L.str.44-(.LPC5_121+8)
	.p2align	2
@ %bb.432:
.LCPI5_444:
	.long	.L.str.43-(.LPC5_122+8)
	.p2align	2
.LBB5_433:
.Ltmp97:
	mov	r4, r1
	mov	r5, r0
.Ltmp98:
	bl	__cxa_end_catch
.Ltmp99:
@ %bb.434:
	mov	r0, r5
	mov	r1, r4
.LBB5_435:
	cmp	r1, r9
	bne	.LBB5_438
@ %bb.436:
	bl	__cxa_begin_catch
	ldr	r1, [r0, #4]
	ldr	r0, .LCPI5_253
.LPC5_253:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_465
	.p2align	2
@ %bb.437:
.LCPI5_445:
	.long	.L.str.42-(.LPC5_123+8)
	.p2align	2
.LBB5_438:
	cmp	r1, #8
	bne	.LBB5_445
@ %bb.439:
	bl	__cxa_begin_catch
	ldr	r1, [r0, #4]
	ldr	r0, .LCPI5_254
.LPC5_254:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_465
	.p2align	2
@ %bb.440:
.LCPI5_446:
	.long	.L.str.41-(.LPC5_124+8)
	.p2align	2
@ %bb.441:
.LCPI5_447:
	.long	.L.str.40-(.LPC5_125+8)
	.p2align	2
@ %bb.442:
.LCPI5_448:
	.long	.L.str.13-(.LPC5_126+8)
	.p2align	2
@ %bb.443:
.LCPI5_449:
	.long	.L.str.36-(.LPC5_127+8)
	.p2align	2
@ %bb.444:
.LCPI5_450:
	.long	.L.str.50-(.LPC5_128+8)
	.p2align	2
.LBB5_445:
	cmp	r1, #7
	bne	.LBB5_448
@ %bb.446:
	bl	__cxa_begin_catch
	mov	r1, r0
	cmp	r0, #0
	ldr	r0, .LCPI5_255
	movwne	r1, #1
.LPC5_255:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_465
	.p2align	2
@ %bb.447:
.LCPI5_451:
.Ltmp179:
	.long	_ZTIl(GOT_PREL)-((.LPC5_129+8)-.Ltmp179)
	.p2align	2
.LBB5_448:
	cmp	r1, #6
	bne	.LBB5_452
@ %bb.449:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI5_256
.LPC5_256:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_465
	.p2align	2
@ %bb.450:
.LCPI5_452:
	.long	.L.str.37-(.LPC5_131+8)
	.p2align	2
@ %bb.451:
.LCPI5_453:
	.long	.L.str.50-(.LPC5_132+8)
	.p2align	2
.LBB5_452:
	cmp	r1, r6
	bne	.LBB5_455
@ %bb.453:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI5_257
.LPC5_257:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_465
	.p2align	2
@ %bb.454:
.LCPI5_454:
	.long	.L.str.48-(.LPC5_130+8)
	.p2align	2
.LBB5_455:
	cmp	r1, #4
	bne	.LBB5_459
@ %bb.456:
	bl	__cxa_begin_catch
	ldrd	r2, r3, [r0]
	ldr	r0, .LCPI5_258
.LPC5_258:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_465
	.p2align	2
@ %bb.457:
.LCPI5_455:
	.long	.L.str.47-(.LPC5_133+8)
	.p2align	2
@ %bb.458:
.LCPI5_456:
	.long	.L.str.46-(.LPC5_134+8)
	.p2align	2
.LBB5_459:
	mov	r4, r1
	bl	__cxa_begin_catch
	cmp	r4, #3
	bne	.LBB5_464
@ %bb.460:
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	blx	r1
	mov	r1, r0
	ldr	r0, .LCPI5_259
.LPC5_259:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_465
	.p2align	2
@ %bb.461:
.LCPI5_457:
	.long	.L.str.45-(.LPC5_135+8)
	.p2align	2
@ %bb.462:
.LCPI5_458:
	.long	.L.str.44-(.LPC5_136+8)
	.p2align	2
@ %bb.463:
.LCPI5_459:
	.long	.L.str.43-(.LPC5_137+8)
	.p2align	2
.LBB5_464:
	ldr	r0, .LCPI5_260
.LPC5_260:
	add	r0, pc, r0
	bl	printf
.LBB5_465:
	bl	__cxa_end_catch
.LBB5_466:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI5_261
	ldr	r1, .LCPI5_262
.LPC5_261:
	add	r0, pc, r0
.LPC5_262:
	add	r1, pc, r1
	bl	printf
	mov	r0, #2
	str	r8, [sp, #32]
	str	r0, [sp, #36]
	mov	r0, #1
	str	r0, [sp, #28]
	mov	r0, #3
	str	r0, [sp, #40]
	mvn	r3, #0
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	str	r0, [sp, #24]
	add	r0, sp, #24
	ldr	r1, .LCPI5_263
	ldr	r2, .LCPI5_264
.LPC5_263:
	add	r1, pc, r1
.LPC5_264:
	add	r2, pc, r2
	bl	__dynamic_cast
	cmp	r0, #0
	bne	.LBB5_501
@ %bb.467:
.Ltmp101:
	bl	__cxa_bad_cast
.Ltmp102:
@ %bb.468:
	.p2align	2
@ %bb.469:
.LCPI5_460:
	.long	.L.str.42-(.LPC5_138+8)
	.p2align	2
.LBB5_470:
.Ltmp100:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.471:
.LCPI5_461:
	.long	.L.str.41-(.LPC5_139+8)
	.p2align	2
@ %bb.472:
.LCPI5_462:
	.long	.L.str.40-(.LPC5_140+8)
	.p2align	2
@ %bb.473:
.LCPI5_463:
	.long	.L.str.14-(.LPC5_141+8)
	.p2align	2
.LBB5_474:
.Ltmp103:
	cmp	r1, r9
	bne	.LBB5_478
@ %bb.475:
	bl	__cxa_begin_catch
	ldr	r1, [r0, #4]
	ldr	r0, .LCPI5_265
.LPC5_265:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_500
	.p2align	2
@ %bb.476:
.LCPI5_464:
	.long	.L.str.36-(.LPC5_142+8)
	.p2align	2
@ %bb.477:
.LCPI5_465:
	.long	.L.str.50-(.LPC5_143+8)
	.p2align	2
.LBB5_478:
	cmp	r1, #8
	bne	.LBB5_483
@ %bb.479:
	bl	__cxa_begin_catch
	ldr	r1, [r0, #4]
	ldr	r0, .LCPI5_266
.LPC5_266:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_500
	.p2align	2
@ %bb.480:
.LCPI5_466:
	.long	_ZTI1E-(.LPC5_144+8)
	.p2align	2
@ %bb.481:
.LCPI5_467:
	.long	.L.str.37-(.LPC5_146+8)
	.p2align	2
@ %bb.482:
.LCPI5_468:
	.long	.L.str.50-(.LPC5_147+8)
	.p2align	2
.LBB5_483:
	cmp	r1, #7
	bne	.LBB5_486
@ %bb.484:
	bl	__cxa_begin_catch
	mov	r1, r0
	cmp	r0, #0
	ldr	r0, .LCPI5_267
	movwne	r1, #1
.LPC5_267:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_500
	.p2align	2
@ %bb.485:
.LCPI5_469:
	.long	.L.str.48-(.LPC5_145+8)
	.p2align	2
.LBB5_486:
	cmp	r1, #6
	bne	.LBB5_489
@ %bb.487:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI5_268
.LPC5_268:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_500
	.p2align	2
@ %bb.488:
.LCPI5_470:
	.long	.L.str.47-(.LPC5_148+8)
	.p2align	2
.LBB5_489:
	cmp	r1, r6
	bne	.LBB5_492
@ %bb.490:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI5_269
.LPC5_269:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_500
	.p2align	2
@ %bb.491:
.LCPI5_471:
	.long	.L.str.46-(.LPC5_149+8)
	.p2align	2
.LBB5_492:
	cmp	r1, #4
	bne	.LBB5_496
@ %bb.493:
	bl	__cxa_begin_catch
	ldrd	r2, r3, [r0]
	ldr	r0, .LCPI5_270
.LPC5_270:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_500
	.p2align	2
@ %bb.494:
.LCPI5_472:
	.long	.L.str.45-(.LPC5_150+8)
	.p2align	2
@ %bb.495:
.LCPI5_473:
	.long	.L.str.44-(.LPC5_151+8)
	.p2align	2
.LBB5_496:
	mov	r4, r1
	bl	__cxa_begin_catch
	cmp	r4, #3
	bne	.LBB5_499
@ %bb.497:
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	blx	r1
	mov	r1, r0
	ldr	r0, .LCPI5_271
.LPC5_271:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_500
	.p2align	2
@ %bb.498:
.LCPI5_474:
	.long	.L.str.43-(.LPC5_152+8)
	.p2align	2
.LBB5_499:
	ldr	r0, .LCPI5_272
.LPC5_272:
	add	r0, pc, r0
	bl	printf
.LBB5_500:
	bl	__cxa_end_catch
.LBB5_501:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI5_273
	ldr	r1, .LCPI5_274
.LPC5_273:
	add	r0, pc, r0
.LPC5_274:
	add	r1, pc, r1
	bl	printf
.Ltmp104:
	bl	__cxa_bad_typeid
.Ltmp105:
@ %bb.502:
	.p2align	2
@ %bb.503:
.LCPI5_475:
	.long	.L.str.42-(.LPC5_153+8)
	.p2align	2
@ %bb.504:
.LCPI5_476:
	.long	.L.str.41-(.LPC5_154+8)
	.p2align	2
.LBB5_505:
.Ltmp106:
	cmp	r1, r9
	bne	.LBB5_511
@ %bb.506:
	bl	__cxa_begin_catch
	ldr	r1, [r0, #4]
	ldr	r0, .LCPI5_275
.LPC5_275:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_537
	.p2align	2
@ %bb.507:
.LCPI5_477:
	.long	.L.str.40-(.LPC5_155+8)
	.p2align	2
@ %bb.508:
.LCPI5_478:
	.long	.L.str.15-(.LPC5_156+8)
	.p2align	2
@ %bb.509:
.LCPI5_479:
	.long	.L.str.36-(.LPC5_157+8)
	.p2align	2
@ %bb.510:
.LCPI5_480:
	.long	.L.str.50-(.LPC5_158+8)
	.p2align	2
.LBB5_511:
	cmp	r1, #8
	bne	.LBB5_516
@ %bb.512:
	bl	__cxa_begin_catch
	ldr	r1, [r0, #4]
	ldr	r0, .LCPI5_276
.LPC5_276:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_537
	.p2align	2
@ %bb.513:
.LCPI5_481:
	.long	_ZTI1X-(.LPC5_159+8)
	.p2align	2
@ %bb.514:
.LCPI5_482:
	.long	.L.str.37-(.LPC5_161+8)
	.p2align	2
@ %bb.515:
.LCPI5_483:
	.long	.L.str.50-(.LPC5_162+8)
	.p2align	2
.LBB5_516:
	cmp	r1, #7
	bne	.LBB5_519
@ %bb.517:
	bl	__cxa_begin_catch
	mov	r1, r0
	cmp	r0, #0
	ldr	r0, .LCPI5_277
	movwne	r1, #1
.LPC5_277:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_537
	.p2align	2
@ %bb.518:
.LCPI5_484:
	.long	.L.str.48-(.LPC5_160+8)
	.p2align	2
.LBB5_519:
	cmp	r1, #6
	bne	.LBB5_522
@ %bb.520:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI5_278
.LPC5_278:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_537
	.p2align	2
@ %bb.521:
.LCPI5_485:
	.long	.L.str.47-(.LPC5_163+8)
	.p2align	2
.LBB5_522:
	cmp	r1, r6
	bne	.LBB5_525
@ %bb.523:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI5_279
.LPC5_279:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_537
	.p2align	2
@ %bb.524:
.LCPI5_486:
	.long	.L.str.46-(.LPC5_164+8)
	.p2align	2
.LBB5_525:
	cmp	r1, #4
	bne	.LBB5_528
@ %bb.526:
	bl	__cxa_begin_catch
	ldrd	r2, r3, [r0]
	ldr	r0, .LCPI5_280
.LPC5_280:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_537
	.p2align	2
@ %bb.527:
.LCPI5_487:
	.long	.L.str.45-(.LPC5_165+8)
	.p2align	2
.LBB5_528:
	mov	r4, r1
	bl	__cxa_begin_catch
	cmp	r4, #3
	bne	.LBB5_536
@ %bb.529:
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	blx	r1
	mov	r1, r0
	ldr	r0, .LCPI5_281
.LPC5_281:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_537
	.p2align	2
@ %bb.530:
.LCPI5_488:
	.long	.L.str.44-(.LPC5_166+8)
	.p2align	2
@ %bb.531:
.LCPI5_489:
	.long	.L.str.43-(.LPC5_167+8)
	.p2align	2
@ %bb.532:
.LCPI5_490:
	.long	.L.str.42-(.LPC5_168+8)
	.p2align	2
@ %bb.533:
.LCPI5_491:
	.long	.L.str.41-(.LPC5_169+8)
	.p2align	2
@ %bb.534:
.LCPI5_492:
	.long	.L.str.40-(.LPC5_170+8)
	.p2align	2
@ %bb.535:
.LCPI5_493:
	.long	.L.str.16-(.LPC5_171+8)
	.p2align	2
.LBB5_536:
	ldr	r0, .LCPI5_282
.LPC5_282:
	add	r0, pc, r0
	bl	printf
.LBB5_537:
	bl	__cxa_end_catch
	mov	r0, #10
	bl	putchar
	movw	r1, #0
	movw	r3, #0
	mov	r0, #77
	movt	r1, #16376
	str	r0, [sp]
	movt	r3, #16388
	mov	r0, #0
	mov	r2, #0
	mov	r4, #0
	bl	_Z11with_floatsddi
	mov	r1, r0
	ldr	r0, .LCPI5_283
.LPC5_283:
	add	r0, pc, r0
	bl	printf
	mov	r0, #8
	str	r4, [sp, #20]
	bl	__cxa_allocate_exception
	mov	r4, r0
.Ltmp107:
	ldr	r1, .LCPI5_284
.LPC5_284:
	add	r1, pc, r1
	bl	_ZNSt12out_of_rangeC1EPKc
.Ltmp108:
@ %bb.538:
.Ltmp110:
	ldr	r1, .LCPI5_285
	mov	r0, r4
.LPC5_285:
	ldr	r1, [pc, r1]
	ldr	r2, .LCPI5_286
.LPC5_286:
	ldr	r2, [pc, r2]
	bl	__cxa_throw
.Ltmp111:
	b	.LBB5_654
.LBB5_539:
.Ltmp112:
	b	.LBB5_547
	.p2align	2
@ %bb.540:
.LCPI5_494:
	.long	.L.str.48-(.LPC5_172+8)
	.p2align	2
@ %bb.541:
.LCPI5_495:
	.long	.L.str.47-(.LPC5_173+8)
	.p2align	2
@ %bb.542:
.LCPI5_496:
	.long	.L.str.46-(.LPC5_174+8)
	.p2align	2
@ %bb.543:
.LCPI5_497:
	.long	.L.str.45-(.LPC5_175+8)
	.p2align	2
@ %bb.544:
.LCPI5_498:
	.long	.L.str.44-(.LPC5_176+8)
	.p2align	2
@ %bb.545:
.LCPI5_499:
	.long	.L.str.43-(.LPC5_177+8)
	.p2align	2
.LBB5_546:
.Ltmp109:
	mov	r5, r0
	mov	r0, r4
	bl	__cxa_free_exception
	mov	r0, r5
.LBB5_547:
	bl	__cxa_begin_catch
	add	r0, sp, #48
	bl	_ZSt17current_exceptionv
	mov	r1, #0
	ldr	r0, [sp, #48]
	str	r1, [sp, #48]
	mov	r7, r8
	ldr	r1, [sp, #20]
	str	r0, [sp, #20]
	cmp	r1, #0
	str	r1, [sp, #12]
	beq	.LBB5_550
@ %bb.548:
	add	r0, sp, #12
	bl	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
	ldr	r0, [sp, #48]
	cmp	r0, #0
	beq	.LBB5_550
@ %bb.549:
	add	r0, sp, #48
	bl	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
.LBB5_550:
.Ltmp113:
	bl	__cxa_end_catch
.Ltmp114:
@ %bb.551:
	ldr	r4, .LCPI5_287
	add	r6, sp, #48
	ldr	r5, .LCPI5_288
	mov	r8, #1
.LPC5_287:
	add	r4, pc, r4
.LPC5_288:
	add	r5, pc, r5
.LBB5_552:                              @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	bl	printf
	ldr	r0, [sp, #20]
	str	r0, [sp, #48]
	cmp	r0, #0
	beq	.LBB5_554
@ %bb.553:                              @   in Loop: Header=BB5_552 Depth=1
	mov	r0, r6
	bl	_ZNSt15__exception_ptr13exception_ptr9_M_addrefEv
.LBB5_554:                              @   in Loop: Header=BB5_552 Depth=1
.Ltmp115:
	mov	r0, r6
	bl	_ZSt17rethrow_exceptionNSt15__exception_ptr13exception_ptrE
.Ltmp116:
	b	.LBB5_593
.LBB5_555:                              @   in Loop: Header=BB5_552 Depth=1
.Ltmp117:
	mov	r11, r0
	ldr	r0, [sp, #48]
	mov	r10, r1
	cmp	r0, #0
	beq	.LBB5_557
@ %bb.556:                              @   in Loop: Header=BB5_552 Depth=1
	mov	r0, r6
	bl	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
.LBB5_557:                              @   in Loop: Header=BB5_552 Depth=1
	cmp	r10, r9
	bne	.LBB5_560
@ %bb.558:                              @   in Loop: Header=BB5_552 Depth=1
	mov	r0, r11
	bl	__cxa_begin_catch
	ldr	r1, [r0, #4]
	ldr	r0, .LCPI5_304
.LPC5_304:
	add	r0, pc, r0
	b	.LBB5_562
	.p2align	2
@ %bb.559:
.LCPI5_500:
	.long	.L.str.42-(.LPC5_178+8)
	.p2align	2
.LBB5_560:                              @   in Loop: Header=BB5_552 Depth=1
	cmp	r10, #8
	bne	.LBB5_565
@ %bb.561:                              @   in Loop: Header=BB5_552 Depth=1
	mov	r0, r11
	bl	__cxa_begin_catch
	ldr	r1, [r0, #4]
	ldr	r0, .LCPI5_305
.LPC5_305:
	add	r0, pc, r0
.LBB5_562:                              @   in Loop: Header=BB5_552 Depth=1
	bl	printf
.LBB5_563:                              @   in Loop: Header=BB5_552 Depth=1
.Ltmp118:
	bl	__cxa_end_catch
.Ltmp119:
	b	.LBB5_579
	.p2align	2
@ %bb.564:
.LCPI5_501:
	.long	.L.str.41-(.LPC5_179+8)
	.p2align	2
.LBB5_565:                              @   in Loop: Header=BB5_552 Depth=1
	cmp	r10, #7
	bne	.LBB5_571
@ %bb.566:                              @   in Loop: Header=BB5_552 Depth=1
	mov	r0, r11
	bl	__cxa_begin_catch
	mov	r1, r0
	cmp	r0, #0
	ldr	r0, .LCPI5_306
	movwne	r1, #1
.LPC5_306:
	add	r0, pc, r0
	b	.LBB5_577
	.p2align	2
@ %bb.567:
.LCPI5_502:
	.long	.L.str.40-(.LPC5_180+8)
	.p2align	2
@ %bb.568:
.LCPI5_503:
	.long	.L.str.17-(.LPC5_181+8)
	.p2align	2
@ %bb.569:
.LCPI5_504:
	.long	.L.str.36-(.LPC5_182+8)
	.p2align	2
@ %bb.570:
.LCPI5_505:
	.long	.L.str.52-(.LPC5_183+8)
	.p2align	2
.LBB5_571:                              @   in Loop: Header=BB5_552 Depth=1
	cmp	r10, #6
	bne	.LBB5_575
@ %bb.572:                              @   in Loop: Header=BB5_552 Depth=1
	mov	r0, r11
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI5_307
.LPC5_307:
	add	r0, pc, r0
	b	.LBB5_577
	.p2align	2
@ %bb.573:
.LCPI5_506:
	.long	.L.str.53-(.LPC5_184+8)
	.p2align	2
@ %bb.574:
.LCPI5_507:
.Ltmp180:
	.long	_ZTId(GOT_PREL)-((.LPC5_185+8)-.Ltmp180)
	.p2align	2
.LBB5_575:                              @   in Loop: Header=BB5_552 Depth=1
	mov	r0, #5
	cmp	r10, r0
	bne	.LBB5_583
@ %bb.576:                              @   in Loop: Header=BB5_552 Depth=1
	mov	r0, r11
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI5_308
.LPC5_308:
	add	r0, pc, r0
.LBB5_577:                              @   in Loop: Header=BB5_552 Depth=1
	bl	printf
.LBB5_578:                              @   in Loop: Header=BB5_552 Depth=1
	bl	__cxa_end_catch
.LBB5_579:                              @   in Loop: Header=BB5_552 Depth=1
	mov	r0, #10
	bl	putchar
	tst	r8, #1
	mov	r8, #0
	bne	.LBB5_552
	b	.LBB5_591
	.p2align	2
@ %bb.580:
.LCPI5_508:
	.long	.L.str.37-(.LPC5_187+8)
	.p2align	2
@ %bb.581:
.LCPI5_509:
	.long	.L.str.53-(.LPC5_188+8)
	.p2align	2
@ %bb.582:
.LCPI5_510:
	.long	.L.str.52-(.LPC5_189+8)
	.p2align	2
.LBB5_583:                              @   in Loop: Header=BB5_552 Depth=1
	mov	r0, r11
	cmp	r10, #4
	bne	.LBB5_586
@ %bb.584:                              @   in Loop: Header=BB5_552 Depth=1
	bl	__cxa_begin_catch
	ldrd	r2, r3, [r0]
	ldr	r0, .LCPI5_309
.LPC5_309:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_578
	.p2align	2
@ %bb.585:
.LCPI5_511:
	.long	.L.str.48-(.LPC5_186+8)
	.p2align	2
.LBB5_586:                              @   in Loop: Header=BB5_552 Depth=1
	bl	__cxa_begin_catch
	cmp	r10, #3
	bne	.LBB5_589
@ %bb.587:                              @   in Loop: Header=BB5_552 Depth=1
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	blx	r1
	mov	r1, r0
	ldr	r0, .LCPI5_310
.LPC5_310:
	add	r0, pc, r0
	b	.LBB5_562
	.p2align	2
@ %bb.588:
.LCPI5_512:
	.long	.L.str.47-(.LPC5_190+8)
	.p2align	2
.LBB5_589:                              @   in Loop: Header=BB5_552 Depth=1
	ldr	r0, .LCPI5_311
.LPC5_311:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_563
	.p2align	2
@ %bb.590:
.LCPI5_513:
	.long	.L.str.46-(.LPC5_191+8)
	.p2align	2
.LBB5_591:
	ldr	r0, .LCPI5_289
	ldr	r1, .LCPI5_290
.LPC5_289:
	add	r0, pc, r0
.LPC5_290:
	add	r1, pc, r1
	bl	printf
	mov	r0, #4
	bl	__cxa_allocate_exception
	ldr	r1, .LCPI5_291
	mov	r4, r0
.LPC5_291:
	ldr	r1, [pc, r1]
	ldr	r2, .LCPI5_292
.LPC5_292:
	add	r2, pc, r2
	bl	__cxa_init_primary_exception
	mov	r0, #42
	mov	r1, r4
	str	r0, [r4]
	add	r0, sp, #44
	bl	_ZNSt15__exception_ptr13exception_ptrC1EPv
.Ltmp121:
	bl	_ZSt17rethrow_exceptionNSt15__exception_ptr13exception_ptrE
.Ltmp122:
@ %bb.592:
.LBB5_593:
	.p2align	2
@ %bb.594:
.LCPI5_514:
	.long	.L.str.45-(.LPC5_192+8)
	.p2align	2
@ %bb.595:
.LCPI5_515:
	.long	.L.str.44-(.LPC5_193+8)
	.p2align	2
.LBB5_596:
.Ltmp123:
	mov	r4, r1
	ldr	r1, [sp, #44]
	mov	r6, #5
	cmp	r1, #0
	beq	.LBB5_598
@ %bb.597:
	add	r1, sp, #44
	mov	r5, r0
	mov	r0, r1
	bl	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
	mov	r0, r5
.LBB5_598:
	cmp	r4, r9
	bne	.LBB5_601
@ %bb.599:
	bl	__cxa_begin_catch
	ldr	r1, [r0, #4]
	ldr	r0, .LCPI5_293
.LPC5_293:
	add	r0, pc, r0
	b	.LBB5_603
	.p2align	2
@ %bb.600:
.LCPI5_516:
	.long	.L.str.43-(.LPC5_194+8)
	.p2align	2
.LBB5_601:
	cmp	r4, #8
	bne	.LBB5_606
@ %bb.602:
	bl	__cxa_begin_catch
	ldr	r1, [r0, #4]
	ldr	r0, .LCPI5_294
.LPC5_294:
	add	r0, pc, r0
.LBB5_603:
	bl	printf
.LBB5_604:
.Ltmp124:
	bl	__cxa_end_catch
.Ltmp125:
	b	.LBB5_623
	.p2align	2
@ %bb.605:
.LCPI5_517:
	.long	.L.str.42-(.LPC5_195+8)
	.p2align	2
.LBB5_606:
	cmp	r4, #7
	bne	.LBB5_611
@ %bb.607:
	bl	__cxa_begin_catch
	mov	r1, r0
	cmp	r0, #0
	ldr	r0, .LCPI5_295
	movwne	r1, #1
.LPC5_295:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_622
	.p2align	2
@ %bb.608:
.LCPI5_518:
	.long	.L.str.41-(.LPC5_196+8)
	.p2align	2
@ %bb.609:
.LCPI5_519:
	.long	.L.str.40-(.LPC5_197+8)
	.p2align	2
@ %bb.610:
.LCPI5_520:
	.long	.L.str.18-(.LPC5_198+8)
	.p2align	2
.LBB5_611:
	cmp	r4, #6
	bne	.LBB5_615
@ %bb.612:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI5_296
.LPC5_296:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_622
	.p2align	2
@ %bb.613:
.LCPI5_521:
	.long	.L.str.1-(.LPC5_199+8)
	.p2align	2
@ %bb.614:
.LCPI5_522:
.Ltmp181:
	.long	_ZTISt13runtime_error(GOT_PREL)-((.LPC5_200+8)-.Ltmp181)
	.p2align	2
.LBB5_615:
	cmp	r4, r6
	bne	.LBB5_620
@ %bb.616:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI5_297
.LPC5_297:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_622
	.p2align	2
@ %bb.617:
.LCPI5_523:
.Ltmp182:
	.long	_ZNSt13runtime_errorD1Ev(GOT_PREL)-((.LPC5_201+8)-.Ltmp182)
	.p2align	2
@ %bb.618:
.LCPI5_524:
	.long	.L.str.47-(.LPC5_203+8)
	.p2align	2
@ %bb.619:
.LCPI5_525:
	.long	.L.str.46-(.LPC5_204+8)
	.p2align	2
.LBB5_620:
	cmp	r4, #4
	bne	.LBB5_626
@ %bb.621:
	bl	__cxa_begin_catch
	ldrd	r2, r3, [r0]
	ldr	r0, .LCPI5_298
.LPC5_298:
	add	r0, pc, r0
	bl	printf
.LBB5_622:
	bl	__cxa_end_catch
.LBB5_623:
	mov	r0, #10
	bl	putchar
	mov	r0, #8
	bl	__cxa_allocate_exception
	mov	r4, r0
.Ltmp127:
	ldr	r1, .LCPI5_299
.LPC5_299:
	add	r1, pc, r1
	bl	_ZNSt11logic_errorC1EPKc
.Ltmp128:
@ %bb.624:
.Ltmp130:
	ldr	r1, .LCPI5_300
	mov	r0, r4
.LPC5_300:
	ldr	r1, [pc, r1]
	ldr	r2, .LCPI5_301
.LPC5_301:
	ldr	r2, [pc, r2]
	bl	__cxa_throw
.Ltmp131:
	b	.LBB5_654
	.p2align	2
@ %bb.625:
.LCPI5_526:
	.long	.L.str.45-(.LPC5_205+8)
	.p2align	2
.LBB5_626:
	bl	__cxa_begin_catch
	cmp	r4, #3
	bne	.LBB5_628
@ %bb.627:
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	blx	r1
	mov	r1, r0
	ldr	r0, .LCPI5_302
.LPC5_302:
	add	r0, pc, r0
	b	.LBB5_603
.LBB5_628:
	ldr	r0, .LCPI5_303
.LPC5_303:
	add	r0, pc, r0
	bl	printf
	b	.LBB5_604
	.p2align	2
@ %bb.629:
.LCPI5_527:
	.long	.L.str.44-(.LPC5_206+8)
	.p2align	2
.LBB5_630:
.Ltmp132:
	b	.LBB5_633
	.p2align	2
@ %bb.631:
.LCPI5_528:
	.long	.L.str.43-(.LPC5_207+8)
	.p2align	2
.LBB5_632:
.Ltmp129:
	mov	r5, r0
	mov	r0, r4
	bl	__cxa_free_exception
	mov	r0, r5
.LBB5_633:
	bl	__cxa_begin_catch
.Ltmp133:
	ldr	r1, .LCPI5_312
	add	r4, sp, #12
.LPC5_312:
	add	r1, pc, r1
	mov	r0, r4
	bl	_ZNSt13runtime_errorC1EPKc
.Ltmp134:
@ %bb.634:
.Ltmp136:
	add	r0, sp, #12
	bl	_ZSt17throw_with_nestedISt13runtime_errorEvOT_
.Ltmp137:
@ %bb.635:
.LBB5_636:
.Ltmp138:
	mov	r5, r0
	add	r0, sp, #12
	mov	r6, r1
	bl	_ZNSt13runtime_errorD1Ev
	b	.LBB5_646
	.p2align	2
@ %bb.637:
.LCPI5_529:
	.long	.L.str.42-(.LPC5_208+8)
	.p2align	2
@ %bb.638:
.LCPI5_530:
	.long	.L.str.41-(.LPC5_209+8)
	.p2align	2
@ %bb.639:
.LCPI5_531:
	.long	.L.str.48-(.LPC5_202+8)
	.p2align	2
@ %bb.640:
.LCPI5_532:
	.long	.L.str.40-(.LPC5_210+8)
	.p2align	2
@ %bb.641:
.LCPI5_533:
	.long	.L.str.19-(.LPC5_211+8)
	.p2align	2
@ %bb.642:
.LCPI5_534:
.Ltmp183:
	.long	_ZTIi(GOT_PREL)-((.LPC5_212+8)-.Ltmp183)
	.p2align	2
@ %bb.643:
.LCPI5_535:
	.long	.L.str.48-(.LPC5_213+8)
	.p2align	2
@ %bb.644:
.LCPI5_536:
	.long	.L.str.47-(.LPC5_214+8)
	.p2align	2
.LBB5_645:
.Ltmp135:
	mov	r6, r1
	mov	r5, r0
.LBB5_646:
.Ltmp139:
	bl	__cxa_end_catch
.Ltmp140:
@ %bb.647:
	cmp	r6, #3
	bne	.LBB5_670
@ %bb.648:
	mov	r0, r5
	mov	r6, #3
	bl	__cxa_begin_catch
	mov	r5, r0
	ldr	r0, [r0]
	ldr	r1, [r0, #8]
	mov	r0, r5
	blx	r1
	mov	r1, r0
	ldr	r0, .LCPI5_313
.LPC5_313:
	add	r0, pc, r0
	bl	printf
.Ltmp141:
	mov	r0, r5
	bl	_ZSt17rethrow_if_nestedISt9exceptionEvRKT_
.Ltmp142:
.LBB5_649:
.Ltmp150:
	bl	__cxa_end_catch
.Ltmp151:
@ %bb.650:
	mov	r0, #20
	bl	__cxa_allocate_exception
	mov	r1, #2
	mov	r2, #1
	mov	r3, #3
	ldr	r6, [sp, #8]                    @ 4-byte Reload
	str	r6, [r0]
	stmib	r0, {r2, r7}
	str	r1, [r0, #12]
	str	r3, [r0, #16]
.Ltmp153:
	ldr	r1, .LCPI5_314
	ldr	r2, .LCPI5_315
.LPC5_314:
	add	r1, pc, r1
.LPC5_315:
	add	r2, pc, r2
	bl	__cxa_throw
.Ltmp154:
	b	.LBB5_654
.LBB5_651:
.Ltmp155:
	cmp	r1, #8
	bne	.LBB5_670
@ %bb.652:
	mov	r5, r0
	bl	__cxa_get_exception_ptr
	ldr	r6, [r0, #4]
	mov	r0, r5
	bl	__cxa_begin_catch
	ldr	r0, .LCPI5_316
	mov	r1, r6
.LPC5_316:
	add	r0, pc, r0
	bl	printf
.Ltmp156:
	bl	__cxa_end_catch
.Ltmp157:
@ %bb.653:
	mov	r0, #5
	str	r0, [sp, #12]
	mov	r0, #4
	bl	__cxa_allocate_exception
	str	r4, [r0]
.Ltmp159:
	ldr	r1, .LCPI5_317
	mov	r2, #0
.LPC5_317:
	ldr	r1, [pc, r1]
	bl	__cxa_throw
.Ltmp160:
.LBB5_654:
	.p2align	2
@ %bb.655:
.LCPI5_537:
	.long	.L.str.46-(.LPC5_215+8)
	.p2align	2
@ %bb.656:
.LCPI5_538:
	.long	.L.str.45-(.LPC5_216+8)
	.p2align	2
.LBB5_657:
.Ltmp161:
	cmp	r1, #11
	bne	.LBB5_670
@ %bb.658:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI5_318
.LPC5_318:
	add	r0, pc, r0
	bl	printf
	bl	__cxa_end_catch
	bl	_ZSt19uncaught_exceptionsv
	mov	r1, r0
	ldr	r0, .LCPI5_319
.LPC5_319:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI5_320
.LPC5_320:
	ldr	r0, [pc, r0]
	ldr	r0, [r0]
	bl	fflush
	ldr	r0, .LCPI5_321
.LPC5_321:
	add	r0, pc, r0
	bl	_ZSt13set_terminatePFvvE
	bl	_ZZ4mainENK4$_23clEv
.LBB5_659:
.Ltmp158:
	b	.LBB5_670
.LBB5_660:
.Ltmp152:
	b	.LBB5_670
	.p2align	2
@ %bb.661:
.LCPI5_539:
	.long	.L.str.44-(.LPC5_217+8)
	.p2align	2
.LBB5_662:
.Ltmp143:
	cmp	r1, r6
	bne	.LBB5_665
@ %bb.663:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	blx	r1
	bl	puts
.Ltmp144:
	bl	__cxa_end_catch
.Ltmp145:
	b	.LBB5_649
.LBB5_664:
.Ltmp146:
.LBB5_665:
.Ltmp147:
	bl	__cxa_end_catch
.Ltmp148:
	b	.LBB5_670
.LBB5_666:
.Ltmp149:
	bl	__clang_call_terminate
.LBB5_667:
.Ltmp120:
	b	.LBB5_670
	.p2align	2
@ %bb.668:
.LCPI5_540:
	.long	.L.str.43-(.LPC5_218+8)
	.p2align	2
.LBB5_669:
.Ltmp126:
.LBB5_670:
	ldr	r0, [sp, #20]
	cmp	r0, #0
	beq	.LBB5_672
@ %bb.671:
	add	r0, sp, #20
	bl	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
.LBB5_672:
	bl	__cxa_end_cleanup
.LBB5_673:
.Ltmp76:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.674:
.LCPI5_219:
	.long	.L.str.42-(.LPC5_219+8)
.LCPI5_220:
	.long	.L.str.41-(.LPC5_220+8)
.LCPI5_221:
	.long	.L.str.40-(.LPC5_221+8)
.LCPI5_222:
	.long	.L.str.20-(.LPC5_222+8)
.LCPI5_223:
.Ltmp184:
	.long	_ZTIi(GOT_PREL)-((.LPC5_223+8)-.Ltmp184)
.LCPI5_224:
	.long	.L.str.36-(.LPC5_224+8)
.LCPI5_225:
	.long	.L.str.56-(.LPC5_225+8)
.LCPI5_226:
	.long	.L.str.37-(.LPC5_226+8)
.LCPI5_227:
	.long	.L.str.56-(.LPC5_227+8)
.LCPI5_228:
	.long	.L.str.48-(.LPC5_228+8)
.LCPI5_229:
	.long	.L.str.47-(.LPC5_229+8)
.LCPI5_230:
	.long	.L.str.46-(.LPC5_230+8)
.LCPI5_231:
	.long	.L.str.45-(.LPC5_231+8)
.LCPI5_232:
	.long	.L.str.44-(.LPC5_232+8)
.LCPI5_233:
	.long	.L.str.43-(.LPC5_233+8)
.LCPI5_234:
	.long	.L.str.42-(.LPC5_234+8)
.LCPI5_235:
	.long	.L.str.41-(.LPC5_235+8)
.LCPI5_236:
	.long	.L.str.40-(.LPC5_236+8)
.LCPI5_237:
	.long	.L.str.21-(.LPC5_237+8)
.LCPI5_238:
.Ltmp185:
	.long	_ZTIi(GOT_PREL)-((.LPC5_238+8)-.Ltmp185)
.LCPI5_239:
.Ltmp186:
	.long	_ZTIi(GOT_PREL)-((.LPC5_239+8)-.Ltmp186)
.LCPI5_240:
	.long	.L.str.57-(.LPC5_240+8)
.LCPI5_241:
.Ltmp187:
	.long	_ZTId(GOT_PREL)-((.LPC5_241+8)-.Ltmp187)
.LCPI5_242:
	.long	.L.str.48-(.LPC5_242+8)
.LCPI5_243:
	.long	.L.str.47-(.LPC5_243+8)
.LCPI5_244:
	.long	.L.str.46-(.LPC5_244+8)
.LCPI5_245:
	.long	.L.str.45-(.LPC5_245+8)
.LCPI5_246:
	.long	.L.str.44-(.LPC5_246+8)
.LCPI5_247:
	.long	.L.str.43-(.LPC5_247+8)
.LCPI5_248:
	.long	.L.str.42-(.LPC5_248+8)
.LCPI5_249:
	.long	.L.str.41-(.LPC5_249+8)
.LCPI5_250:
	.long	.L.str.40-(.LPC5_250+8)
.LCPI5_251:
	.long	.L.str.22-(.LPC5_251+8)
.LCPI5_252:
	.long	.L.str.58-(.LPC5_252+8)
.LCPI5_253:
	.long	.L.str.48-(.LPC5_253+8)
.LCPI5_254:
	.long	.L.str.47-(.LPC5_254+8)
.LCPI5_255:
	.long	.L.str.46-(.LPC5_255+8)
.LCPI5_256:
	.long	.L.str.45-(.LPC5_256+8)
.LCPI5_257:
	.long	.L.str.44-(.LPC5_257+8)
.LCPI5_258:
	.long	.L.str.43-(.LPC5_258+8)
.LCPI5_259:
	.long	.L.str.42-(.LPC5_259+8)
.LCPI5_260:
	.long	.L.str.41-(.LPC5_260+8)
.LCPI5_261:
	.long	.L.str.40-(.LPC5_261+8)
.LCPI5_262:
	.long	.L.str.23-(.LPC5_262+8)
.LCPI5_263:
	.long	_ZTI1A-(.LPC5_263+8)
.LCPI5_264:
	.long	_ZTI1V-(.LPC5_264+8)
.LCPI5_265:
	.long	.L.str.48-(.LPC5_265+8)
.LCPI5_266:
	.long	.L.str.47-(.LPC5_266+8)
.LCPI5_267:
	.long	.L.str.46-(.LPC5_267+8)
.LCPI5_268:
	.long	.L.str.45-(.LPC5_268+8)
.LCPI5_269:
	.long	.L.str.44-(.LPC5_269+8)
.LCPI5_270:
	.long	.L.str.43-(.LPC5_270+8)
.LCPI5_271:
	.long	.L.str.42-(.LPC5_271+8)
.LCPI5_272:
	.long	.L.str.41-(.LPC5_272+8)
.LCPI5_273:
	.long	.L.str.40-(.LPC5_273+8)
.LCPI5_274:
	.long	.L.str.24-(.LPC5_274+8)
.LCPI5_275:
	.long	.L.str.48-(.LPC5_275+8)
.LCPI5_276:
	.long	.L.str.47-(.LPC5_276+8)
.LCPI5_277:
	.long	.L.str.46-(.LPC5_277+8)
.LCPI5_278:
	.long	.L.str.45-(.LPC5_278+8)
.LCPI5_279:
	.long	.L.str.44-(.LPC5_279+8)
.LCPI5_280:
	.long	.L.str.43-(.LPC5_280+8)
.LCPI5_281:
	.long	.L.str.42-(.LPC5_281+8)
.LCPI5_282:
	.long	.L.str.41-(.LPC5_282+8)
.LCPI5_283:
	.long	.L.str.25-(.LPC5_283+8)
.LCPI5_284:
	.long	.L.str.26-(.LPC5_284+8)
.LCPI5_285:
.Ltmp188:
	.long	_ZTISt12out_of_range(GOT_PREL)-((.LPC5_285+8)-.Ltmp188)
.LCPI5_286:
.Ltmp189:
	.long	_ZNSt12out_of_rangeD1Ev(GOT_PREL)-((.LPC5_286+8)-.Ltmp189)
.LCPI5_287:
	.long	.L.str.40-(.LPC5_287+8)
.LCPI5_288:
	.long	.L.str.27-(.LPC5_288+8)
.LCPI5_289:
	.long	.L.str.40-(.LPC5_289+8)
.LCPI5_290:
	.long	.L.str.28-(.LPC5_290+8)
.LCPI5_291:
.Ltmp190:
	.long	_ZTIi(GOT_PREL)-((.LPC5_291+8)-.Ltmp190)
.LCPI5_292:
	.long	_ZNSt15__exception_ptr12__dest_thunkIiEEvPv-(.LPC5_292+8)
.LCPI5_293:
	.long	.L.str.48-(.LPC5_293+8)
.LCPI5_294:
	.long	.L.str.47-(.LPC5_294+8)
.LCPI5_295:
	.long	.L.str.46-(.LPC5_295+8)
.LCPI5_296:
	.long	.L.str.45-(.LPC5_296+8)
.LCPI5_297:
	.long	.L.str.44-(.LPC5_297+8)
.LCPI5_298:
	.long	.L.str.43-(.LPC5_298+8)
.LCPI5_299:
	.long	.L.str.29-(.LPC5_299+8)
.LCPI5_300:
.Ltmp191:
	.long	_ZTISt11logic_error(GOT_PREL)-((.LPC5_300+8)-.Ltmp191)
.LCPI5_301:
.Ltmp192:
	.long	_ZNSt11logic_errorD1Ev(GOT_PREL)-((.LPC5_301+8)-.Ltmp192)
.LCPI5_302:
	.long	.L.str.42-(.LPC5_302+8)
.LCPI5_303:
	.long	.L.str.41-(.LPC5_303+8)
.LCPI5_304:
	.long	.L.str.48-(.LPC5_304+8)
.LCPI5_305:
	.long	.L.str.47-(.LPC5_305+8)
.LCPI5_306:
	.long	.L.str.46-(.LPC5_306+8)
.LCPI5_307:
	.long	.L.str.45-(.LPC5_307+8)
.LCPI5_308:
	.long	.L.str.44-(.LPC5_308+8)
.LCPI5_309:
	.long	.L.str.43-(.LPC5_309+8)
.LCPI5_310:
	.long	.L.str.42-(.LPC5_310+8)
.LCPI5_311:
	.long	.L.str.41-(.LPC5_311+8)
.LCPI5_312:
	.long	.L.str.30-(.LPC5_312+8)
.LCPI5_313:
	.long	.L.str.31-(.LPC5_313+8)
.LCPI5_314:
	.long	_ZTI1C-(.LPC5_314+8)
.LCPI5_315:
	.long	_ZN1CD2Ev-(.LPC5_315+8)
.LCPI5_316:
	.long	.L.str.33-(.LPC5_316+8)
.LCPI5_317:
.Ltmp193:
	.long	_ZTIPi(GOT_PREL)-((.LPC5_317+8)-.Ltmp193)
.LCPI5_318:
	.long	.L.str.34-(.LPC5_318+8)
.LCPI5_319:
	.long	.L.str.35-(.LPC5_319+8)
.LCPI5_320:
.Ltmp194:
	.long	stdout(GOT_PREL)-((.LPC5_320+8)-.Ltmp194)
.LCPI5_321:
	.long	_ZZ4mainEN4$_228__invokeEv-(.LPC5_321+8)
.Lfunc_end5:
	.size	main, .Lfunc_end5-main
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table5:
.Lexception4:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase1-.Lttbaseref1
.Lttbaseref1:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end4-.Lcst_begin4
.Lcst_begin4:
	.uleb128 .Ltmp23-.Lfunc_begin4          @ >> Call Site 1 <<
	.uleb128 .Ltmp24-.Ltmp23                @   Call between .Ltmp23 and .Ltmp24
	.uleb128 .Ltmp25-.Lfunc_begin4          @     jumps to .Ltmp25
	.byte	9                               @   On action: 5
	.uleb128 .Ltmp24-.Lfunc_begin4          @ >> Call Site 2 <<
	.uleb128 .Ltmp26-.Ltmp24                @   Call between .Ltmp24 and .Ltmp26
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp26-.Lfunc_begin4          @ >> Call Site 3 <<
	.uleb128 .Ltmp27-.Ltmp26                @   Call between .Ltmp26 and .Ltmp27
	.uleb128 .Ltmp28-.Lfunc_begin4          @     jumps to .Ltmp28
	.byte	25                              @   On action: 13
	.uleb128 .Ltmp27-.Lfunc_begin4          @ >> Call Site 4 <<
	.uleb128 .Ltmp29-.Ltmp27                @   Call between .Ltmp27 and .Ltmp29
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp29-.Lfunc_begin4          @ >> Call Site 5 <<
	.uleb128 .Ltmp30-.Ltmp29                @   Call between .Ltmp29 and .Ltmp30
	.uleb128 .Ltmp31-.Lfunc_begin4          @     jumps to .Ltmp31
	.byte	25                              @   On action: 13
	.uleb128 .Ltmp30-.Lfunc_begin4          @ >> Call Site 6 <<
	.uleb128 .Ltmp32-.Ltmp30                @   Call between .Ltmp30 and .Ltmp32
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp32-.Lfunc_begin4          @ >> Call Site 7 <<
	.uleb128 .Ltmp33-.Ltmp32                @   Call between .Ltmp32 and .Ltmp33
	.uleb128 .Ltmp34-.Lfunc_begin4          @     jumps to .Ltmp34
	.byte	25                              @   On action: 13
	.uleb128 .Ltmp33-.Lfunc_begin4          @ >> Call Site 8 <<
	.uleb128 .Ltmp35-.Ltmp33                @   Call between .Ltmp33 and .Ltmp35
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp35-.Lfunc_begin4          @ >> Call Site 9 <<
	.uleb128 .Ltmp36-.Ltmp35                @   Call between .Ltmp35 and .Ltmp36
	.uleb128 .Ltmp37-.Lfunc_begin4          @     jumps to .Ltmp37
	.byte	25                              @   On action: 13
	.uleb128 .Ltmp36-.Lfunc_begin4          @ >> Call Site 10 <<
	.uleb128 .Ltmp38-.Ltmp36                @   Call between .Ltmp36 and .Ltmp38
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp38-.Lfunc_begin4          @ >> Call Site 11 <<
	.uleb128 .Ltmp39-.Ltmp38                @   Call between .Ltmp38 and .Ltmp39
	.uleb128 .Ltmp40-.Lfunc_begin4          @     jumps to .Ltmp40
	.byte	25                              @   On action: 13
	.uleb128 .Ltmp39-.Lfunc_begin4          @ >> Call Site 12 <<
	.uleb128 .Ltmp41-.Ltmp39                @   Call between .Ltmp39 and .Ltmp41
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp41-.Lfunc_begin4          @ >> Call Site 13 <<
	.uleb128 .Ltmp42-.Ltmp41                @   Call between .Ltmp41 and .Ltmp42
	.uleb128 .Ltmp43-.Lfunc_begin4          @     jumps to .Ltmp43
	.byte	25                              @   On action: 13
	.uleb128 .Ltmp42-.Lfunc_begin4          @ >> Call Site 14 <<
	.uleb128 .Ltmp44-.Ltmp42                @   Call between .Ltmp42 and .Ltmp44
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp44-.Lfunc_begin4          @ >> Call Site 15 <<
	.uleb128 .Ltmp45-.Ltmp44                @   Call between .Ltmp44 and .Ltmp45
	.uleb128 .Ltmp46-.Lfunc_begin4          @     jumps to .Ltmp46
	.byte	25                              @   On action: 13
	.uleb128 .Ltmp45-.Lfunc_begin4          @ >> Call Site 16 <<
	.uleb128 .Ltmp47-.Ltmp45                @   Call between .Ltmp45 and .Ltmp47
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp47-.Lfunc_begin4          @ >> Call Site 17 <<
	.uleb128 .Ltmp48-.Ltmp47                @   Call between .Ltmp47 and .Ltmp48
	.uleb128 .Ltmp49-.Lfunc_begin4          @     jumps to .Ltmp49
	.byte	25                              @   On action: 13
	.uleb128 .Ltmp48-.Lfunc_begin4          @ >> Call Site 18 <<
	.uleb128 .Ltmp50-.Ltmp48                @   Call between .Ltmp48 and .Ltmp50
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp50-.Lfunc_begin4          @ >> Call Site 19 <<
	.uleb128 .Ltmp51-.Ltmp50                @   Call between .Ltmp50 and .Ltmp51
	.uleb128 .Ltmp52-.Lfunc_begin4          @     jumps to .Ltmp52
	.byte	25                              @   On action: 13
	.uleb128 .Ltmp51-.Lfunc_begin4          @ >> Call Site 20 <<
	.uleb128 .Ltmp53-.Ltmp51                @   Call between .Ltmp51 and .Ltmp53
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp53-.Lfunc_begin4          @ >> Call Site 21 <<
	.uleb128 .Ltmp54-.Ltmp53                @   Call between .Ltmp53 and .Ltmp54
	.uleb128 .Ltmp55-.Lfunc_begin4          @     jumps to .Ltmp55
	.byte	25                              @   On action: 13
	.uleb128 .Ltmp54-.Lfunc_begin4          @ >> Call Site 22 <<
	.uleb128 .Ltmp56-.Ltmp54                @   Call between .Ltmp54 and .Ltmp56
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp56-.Lfunc_begin4          @ >> Call Site 23 <<
	.uleb128 .Ltmp57-.Ltmp56                @   Call between .Ltmp56 and .Ltmp57
	.uleb128 .Ltmp58-.Lfunc_begin4          @     jumps to .Ltmp58
	.byte	25                              @   On action: 13
	.uleb128 .Ltmp57-.Lfunc_begin4          @ >> Call Site 24 <<
	.uleb128 .Ltmp59-.Ltmp57                @   Call between .Ltmp57 and .Ltmp59
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp59-.Lfunc_begin4          @ >> Call Site 25 <<
	.uleb128 .Ltmp60-.Ltmp59                @   Call between .Ltmp59 and .Ltmp60
	.uleb128 .Ltmp61-.Lfunc_begin4          @     jumps to .Ltmp61
	.byte	25                              @   On action: 13
	.uleb128 .Ltmp60-.Lfunc_begin4          @ >> Call Site 26 <<
	.uleb128 .Ltmp62-.Ltmp60                @   Call between .Ltmp60 and .Ltmp62
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp62-.Lfunc_begin4          @ >> Call Site 27 <<
	.uleb128 .Ltmp63-.Ltmp62                @   Call between .Ltmp62 and .Ltmp63
	.uleb128 .Ltmp64-.Lfunc_begin4          @     jumps to .Ltmp64
	.byte	25                              @   On action: 13
	.uleb128 .Ltmp63-.Lfunc_begin4          @ >> Call Site 28 <<
	.uleb128 .Ltmp65-.Ltmp63                @   Call between .Ltmp63 and .Ltmp65
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp65-.Lfunc_begin4          @ >> Call Site 29 <<
	.uleb128 .Ltmp66-.Ltmp65                @   Call between .Ltmp65 and .Ltmp66
	.uleb128 .Ltmp67-.Lfunc_begin4          @     jumps to .Ltmp67
	.byte	25                              @   On action: 13
	.uleb128 .Ltmp68-.Lfunc_begin4          @ >> Call Site 30 <<
	.uleb128 .Ltmp69-.Ltmp68                @   Call between .Ltmp68 and .Ltmp69
	.uleb128 .Ltmp70-.Lfunc_begin4          @     jumps to .Ltmp70
	.byte	25                              @   On action: 13
	.uleb128 .Ltmp69-.Lfunc_begin4          @ >> Call Site 31 <<
	.uleb128 .Ltmp71-.Ltmp69                @   Call between .Ltmp69 and .Ltmp71
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp71-.Lfunc_begin4          @ >> Call Site 32 <<
	.uleb128 .Ltmp72-.Ltmp71                @   Call between .Ltmp71 and .Ltmp72
	.uleb128 .Ltmp73-.Lfunc_begin4          @     jumps to .Ltmp73
	.byte	25                              @   On action: 13
	.uleb128 .Ltmp74-.Lfunc_begin4          @ >> Call Site 33 <<
	.uleb128 .Ltmp75-.Ltmp74                @   Call between .Ltmp74 and .Ltmp75
	.uleb128 .Ltmp76-.Lfunc_begin4          @     jumps to .Ltmp76
	.byte	11                              @   On action: 6
	.uleb128 .Ltmp75-.Lfunc_begin4          @ >> Call Site 34 <<
	.uleb128 .Ltmp77-.Ltmp75                @   Call between .Ltmp75 and .Ltmp77
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp77-.Lfunc_begin4          @ >> Call Site 35 <<
	.uleb128 .Ltmp78-.Ltmp77                @   Call between .Ltmp77 and .Ltmp78
	.uleb128 .Ltmp79-.Lfunc_begin4          @     jumps to .Ltmp79
	.byte	37                              @   On action: 19
	.uleb128 .Ltmp78-.Lfunc_begin4          @ >> Call Site 36 <<
	.uleb128 .Ltmp80-.Ltmp78                @   Call between .Ltmp78 and .Ltmp80
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp80-.Lfunc_begin4          @ >> Call Site 37 <<
	.uleb128 .Ltmp81-.Ltmp80                @   Call between .Ltmp80 and .Ltmp81
	.uleb128 .Ltmp82-.Lfunc_begin4          @     jumps to .Ltmp82
	.byte	25                              @   On action: 13
	.uleb128 .Ltmp81-.Lfunc_begin4          @ >> Call Site 38 <<
	.uleb128 .Ltmp83-.Ltmp81                @   Call between .Ltmp81 and .Ltmp83
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp83-.Lfunc_begin4          @ >> Call Site 39 <<
	.uleb128 .Ltmp84-.Ltmp83                @   Call between .Ltmp83 and .Ltmp84
	.uleb128 .Ltmp85-.Lfunc_begin4          @     jumps to .Ltmp85
	.byte	37                              @   On action: 19
	.uleb128 .Ltmp84-.Lfunc_begin4          @ >> Call Site 40 <<
	.uleb128 .Ltmp86-.Ltmp84                @   Call between .Ltmp84 and .Ltmp86
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp86-.Lfunc_begin4          @ >> Call Site 41 <<
	.uleb128 .Ltmp87-.Ltmp86                @   Call between .Ltmp86 and .Ltmp87
	.uleb128 .Ltmp88-.Lfunc_begin4          @     jumps to .Ltmp88
	.byte	37                              @   On action: 19
	.uleb128 .Ltmp87-.Lfunc_begin4          @ >> Call Site 42 <<
	.uleb128 .Ltmp89-.Ltmp87                @   Call between .Ltmp87 and .Ltmp89
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp89-.Lfunc_begin4          @ >> Call Site 43 <<
	.uleb128 .Ltmp90-.Ltmp89                @   Call between .Ltmp89 and .Ltmp90
	.uleb128 .Ltmp91-.Lfunc_begin4          @     jumps to .Ltmp91
	.byte	25                              @   On action: 13
	.uleb128 .Ltmp90-.Lfunc_begin4          @ >> Call Site 44 <<
	.uleb128 .Ltmp92-.Ltmp90                @   Call between .Ltmp90 and .Ltmp92
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp92-.Lfunc_begin4          @ >> Call Site 45 <<
	.uleb128 .Ltmp93-.Ltmp92                @   Call between .Ltmp92 and .Ltmp93
	.uleb128 .Ltmp94-.Lfunc_begin4          @     jumps to .Ltmp94
	.byte	27                              @   On action: 14
	.uleb128 .Ltmp93-.Lfunc_begin4          @ >> Call Site 46 <<
	.uleb128 .Ltmp95-.Ltmp93                @   Call between .Ltmp93 and .Ltmp95
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp95-.Lfunc_begin4          @ >> Call Site 47 <<
	.uleb128 .Ltmp96-.Ltmp95                @   Call between .Ltmp95 and .Ltmp96
	.uleb128 .Ltmp97-.Lfunc_begin4          @     jumps to .Ltmp97
	.byte	25                              @   On action: 13
	.uleb128 .Ltmp98-.Lfunc_begin4          @ >> Call Site 48 <<
	.uleb128 .Ltmp99-.Ltmp98                @   Call between .Ltmp98 and .Ltmp99
	.uleb128 .Ltmp100-.Lfunc_begin4         @     jumps to .Ltmp100
	.byte	11                              @   On action: 6
	.uleb128 .Ltmp99-.Lfunc_begin4          @ >> Call Site 49 <<
	.uleb128 .Ltmp101-.Ltmp99               @   Call between .Ltmp99 and .Ltmp101
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp101-.Lfunc_begin4         @ >> Call Site 50 <<
	.uleb128 .Ltmp102-.Ltmp101              @   Call between .Ltmp101 and .Ltmp102
	.uleb128 .Ltmp103-.Lfunc_begin4         @     jumps to .Ltmp103
	.byte	25                              @   On action: 13
	.uleb128 .Ltmp102-.Lfunc_begin4         @ >> Call Site 51 <<
	.uleb128 .Ltmp104-.Ltmp102              @   Call between .Ltmp102 and .Ltmp104
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp104-.Lfunc_begin4         @ >> Call Site 52 <<
	.uleb128 .Ltmp105-.Ltmp104              @   Call between .Ltmp104 and .Ltmp105
	.uleb128 .Ltmp106-.Lfunc_begin4         @     jumps to .Ltmp106
	.byte	25                              @   On action: 13
	.uleb128 .Ltmp105-.Lfunc_begin4         @ >> Call Site 53 <<
	.uleb128 .Ltmp107-.Ltmp105              @   Call between .Ltmp105 and .Ltmp107
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp107-.Lfunc_begin4         @ >> Call Site 54 <<
	.uleb128 .Ltmp108-.Ltmp107              @   Call between .Ltmp107 and .Ltmp108
	.uleb128 .Ltmp109-.Lfunc_begin4         @     jumps to .Ltmp109
	.byte	11                              @   On action: 6
	.uleb128 .Ltmp110-.Lfunc_begin4         @ >> Call Site 55 <<
	.uleb128 .Ltmp111-.Ltmp110              @   Call between .Ltmp110 and .Ltmp111
	.uleb128 .Ltmp112-.Lfunc_begin4         @     jumps to .Ltmp112
	.byte	11                              @   On action: 6
	.uleb128 .Ltmp111-.Lfunc_begin4         @ >> Call Site 56 <<
	.uleb128 .Ltmp113-.Ltmp111              @   Call between .Ltmp111 and .Ltmp113
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp113-.Lfunc_begin4         @ >> Call Site 57 <<
	.uleb128 .Ltmp114-.Ltmp113              @   Call between .Ltmp113 and .Ltmp114
	.uleb128 .Ltmp126-.Lfunc_begin4         @     jumps to .Ltmp126
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp115-.Lfunc_begin4         @ >> Call Site 58 <<
	.uleb128 .Ltmp116-.Ltmp115              @   Call between .Ltmp115 and .Ltmp116
	.uleb128 .Ltmp117-.Lfunc_begin4         @     jumps to .Ltmp117
	.byte	25                              @   On action: 13
	.uleb128 .Ltmp116-.Lfunc_begin4         @ >> Call Site 59 <<
	.uleb128 .Ltmp118-.Ltmp116              @   Call between .Ltmp116 and .Ltmp118
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp118-.Lfunc_begin4         @ >> Call Site 60 <<
	.uleb128 .Ltmp119-.Ltmp118              @   Call between .Ltmp118 and .Ltmp119
	.uleb128 .Ltmp120-.Lfunc_begin4         @     jumps to .Ltmp120
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp119-.Lfunc_begin4         @ >> Call Site 61 <<
	.uleb128 .Ltmp121-.Ltmp119              @   Call between .Ltmp119 and .Ltmp121
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp121-.Lfunc_begin4         @ >> Call Site 62 <<
	.uleb128 .Ltmp122-.Ltmp121              @   Call between .Ltmp121 and .Ltmp122
	.uleb128 .Ltmp123-.Lfunc_begin4         @     jumps to .Ltmp123
	.byte	25                              @   On action: 13
	.uleb128 .Ltmp122-.Lfunc_begin4         @ >> Call Site 63 <<
	.uleb128 .Ltmp124-.Ltmp122              @   Call between .Ltmp122 and .Ltmp124
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp124-.Lfunc_begin4         @ >> Call Site 64 <<
	.uleb128 .Ltmp125-.Ltmp124              @   Call between .Ltmp124 and .Ltmp125
	.uleb128 .Ltmp126-.Lfunc_begin4         @     jumps to .Ltmp126
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp125-.Lfunc_begin4         @ >> Call Site 65 <<
	.uleb128 .Ltmp127-.Ltmp125              @   Call between .Ltmp125 and .Ltmp127
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp127-.Lfunc_begin4         @ >> Call Site 66 <<
	.uleb128 .Ltmp128-.Ltmp127              @   Call between .Ltmp127 and .Ltmp128
	.uleb128 .Ltmp129-.Lfunc_begin4         @     jumps to .Ltmp129
	.byte	11                              @   On action: 6
	.uleb128 .Ltmp130-.Lfunc_begin4         @ >> Call Site 67 <<
	.uleb128 .Ltmp131-.Ltmp130              @   Call between .Ltmp130 and .Ltmp131
	.uleb128 .Ltmp132-.Lfunc_begin4         @     jumps to .Ltmp132
	.byte	11                              @   On action: 6
	.uleb128 .Ltmp131-.Lfunc_begin4         @ >> Call Site 68 <<
	.uleb128 .Ltmp133-.Ltmp131              @   Call between .Ltmp131 and .Ltmp133
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp133-.Lfunc_begin4         @ >> Call Site 69 <<
	.uleb128 .Ltmp134-.Ltmp133              @   Call between .Ltmp133 and .Ltmp134
	.uleb128 .Ltmp135-.Lfunc_begin4         @     jumps to .Ltmp135
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp136-.Lfunc_begin4         @ >> Call Site 70 <<
	.uleb128 .Ltmp137-.Ltmp136              @   Call between .Ltmp136 and .Ltmp137
	.uleb128 .Ltmp138-.Lfunc_begin4         @     jumps to .Ltmp138
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp139-.Lfunc_begin4         @ >> Call Site 71 <<
	.uleb128 .Ltmp140-.Ltmp139              @   Call between .Ltmp139 and .Ltmp140
	.uleb128 .Ltmp149-.Lfunc_begin4         @     jumps to .Ltmp149
	.byte	11                              @   On action: 6
	.uleb128 .Ltmp140-.Lfunc_begin4         @ >> Call Site 72 <<
	.uleb128 .Ltmp141-.Ltmp140              @   Call between .Ltmp140 and .Ltmp141
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp141-.Lfunc_begin4         @ >> Call Site 73 <<
	.uleb128 .Ltmp142-.Ltmp141              @   Call between .Ltmp141 and .Ltmp142
	.uleb128 .Ltmp143-.Lfunc_begin4         @     jumps to .Ltmp143
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp150-.Lfunc_begin4         @ >> Call Site 74 <<
	.uleb128 .Ltmp151-.Ltmp150              @   Call between .Ltmp150 and .Ltmp151
	.uleb128 .Ltmp152-.Lfunc_begin4         @     jumps to .Ltmp152
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp151-.Lfunc_begin4         @ >> Call Site 75 <<
	.uleb128 .Ltmp153-.Ltmp151              @   Call between .Ltmp151 and .Ltmp153
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp153-.Lfunc_begin4         @ >> Call Site 76 <<
	.uleb128 .Ltmp154-.Ltmp153              @   Call between .Ltmp153 and .Ltmp154
	.uleb128 .Ltmp155-.Lfunc_begin4         @     jumps to .Ltmp155
	.byte	5                               @   On action: 3
	.uleb128 .Ltmp154-.Lfunc_begin4         @ >> Call Site 77 <<
	.uleb128 .Ltmp156-.Ltmp154              @   Call between .Ltmp154 and .Ltmp156
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp156-.Lfunc_begin4         @ >> Call Site 78 <<
	.uleb128 .Ltmp157-.Ltmp156              @   Call between .Ltmp156 and .Ltmp157
	.uleb128 .Ltmp158-.Lfunc_begin4         @     jumps to .Ltmp158
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp157-.Lfunc_begin4         @ >> Call Site 79 <<
	.uleb128 .Ltmp159-.Ltmp157              @   Call between .Ltmp157 and .Ltmp159
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp159-.Lfunc_begin4         @ >> Call Site 80 <<
	.uleb128 .Ltmp160-.Ltmp159              @   Call between .Ltmp159 and .Ltmp160
	.uleb128 .Ltmp161-.Lfunc_begin4         @     jumps to .Ltmp161
	.byte	7                               @   On action: 4
	.uleb128 .Ltmp160-.Lfunc_begin4         @ >> Call Site 81 <<
	.uleb128 .Ltmp144-.Ltmp160              @   Call between .Ltmp160 and .Ltmp144
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp144-.Lfunc_begin4         @ >> Call Site 82 <<
	.uleb128 .Ltmp145-.Ltmp144              @   Call between .Ltmp144 and .Ltmp145
	.uleb128 .Ltmp146-.Lfunc_begin4         @     jumps to .Ltmp146
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp147-.Lfunc_begin4         @ >> Call Site 83 <<
	.uleb128 .Ltmp148-.Ltmp147              @   Call between .Ltmp147 and .Ltmp148
	.uleb128 .Ltmp149-.Lfunc_begin4         @     jumps to .Ltmp149
	.byte	11                              @   On action: 6
	.uleb128 .Ltmp148-.Lfunc_begin4         @ >> Call Site 84 <<
	.uleb128 .Lfunc_end5-.Ltmp148           @   Call between .Ltmp148 and .Lfunc_end5
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end4:
	.byte	0                               @ >> Action Record 1 <<
                                        @   Cleanup
	.byte	0                               @   No further actions
	.byte	3                               @ >> Action Record 2 <<
                                        @   Catch TypeInfo 3
	.byte	125                             @   Continue to action 1
	.byte	8                               @ >> Action Record 3 <<
                                        @   Catch TypeInfo 8
	.byte	123                             @   Continue to action 1
	.byte	11                              @ >> Action Record 4 <<
                                        @   Catch TypeInfo 11
	.byte	121                             @   Continue to action 1
	.byte	1                               @ >> Action Record 5 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.byte	2                               @ >> Action Record 6 <<
                                        @   Catch TypeInfo 2
	.byte	0                               @   No further actions
	.byte	3                               @ >> Action Record 7 <<
                                        @   Catch TypeInfo 3
	.byte	125                             @   Continue to action 6
	.byte	4                               @ >> Action Record 8 <<
                                        @   Catch TypeInfo 4
	.byte	125                             @   Continue to action 7
	.byte	5                               @ >> Action Record 9 <<
                                        @   Catch TypeInfo 5
	.byte	125                             @   Continue to action 8
	.byte	6                               @ >> Action Record 10 <<
                                        @   Catch TypeInfo 6
	.byte	125                             @   Continue to action 9
	.byte	7                               @ >> Action Record 11 <<
                                        @   Catch TypeInfo 7
	.byte	125                             @   Continue to action 10
	.byte	8                               @ >> Action Record 12 <<
                                        @   Catch TypeInfo 8
	.byte	125                             @   Continue to action 11
	.byte	9                               @ >> Action Record 13 <<
                                        @   Catch TypeInfo 9
	.byte	125                             @   Continue to action 12
	.byte	10                              @ >> Action Record 14 <<
                                        @   Catch TypeInfo 10
	.byte	125                             @   Continue to action 13
	.byte	6                               @ >> Action Record 15 <<
                                        @   Catch TypeInfo 6
	.byte	113                             @   Continue to action 8
	.byte	7                               @ >> Action Record 16 <<
                                        @   Catch TypeInfo 7
	.byte	125                             @   Continue to action 15
	.byte	8                               @ >> Action Record 17 <<
                                        @   Catch TypeInfo 8
	.byte	125                             @   Continue to action 16
	.byte	9                               @ >> Action Record 18 <<
                                        @   Catch TypeInfo 9
	.byte	125                             @   Continue to action 17
	.byte	5                               @ >> Action Record 19 <<
                                        @   Catch TypeInfo 5
	.byte	125                             @   Continue to action 18
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	_ZTIPKi(target2)                @ TypeInfo 11
	.long	_ZTISt9bad_alloc(target2)       @ TypeInfo 10
	.long	_ZTI1B(target2)                 @ TypeInfo 9
	.long	_ZTI1A(target2)                 @ TypeInfo 8
	.long	_ZTIPKv(target2)                @ TypeInfo 7
	.long	_ZTIl(target2)                  @ TypeInfo 6
	.long	_ZTIi(target2)                  @ TypeInfo 5
	.long	_ZTId(target2)                  @ TypeInfo 4
	.long	_ZTISt9exception(target2)       @ TypeInfo 3
	.long	0                               @ TypeInfo 2
	.long	_ZTI5Fault(target2)             @ TypeInfo 1
.Lttbase1:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text.__clang_call_terminate,"axG",%progbits,__clang_call_terminate,comdat
	.hidden	__clang_call_terminate          @ -- Begin function __clang_call_terminate
	.weak	__clang_call_terminate
	.p2align	2
	.type	__clang_call_terminate,%function
	.code	32                              @ @__clang_call_terminate
__clang_call_terminate:
	.fnstart
@ %bb.0:
	bl	__cxa_begin_catch
	bl	_ZSt9terminatev
.Lfunc_end6:
	.size	__clang_call_terminate, .Lfunc_end6-__clang_call_terminate
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZSt17throw_with_nestedISt13runtime_errorEvOT_,"axG",%progbits,_ZSt17throw_with_nestedISt13runtime_errorEvOT_,comdat
	.weak	_ZSt17throw_with_nestedISt13runtime_errorEvOT_ @ -- Begin function _ZSt17throw_with_nestedISt13runtime_errorEvOT_
	.p2align	2
	.type	_ZSt17throw_with_nestedISt13runtime_errorEvOT_,%function
	.code	32                              @ @_ZSt17throw_with_nestedISt13runtime_errorEvOT_
_ZSt17throw_with_nestedISt13runtime_errorEvOT_:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r4, r0
	mov	r0, #16
	bl	__cxa_allocate_exception
	mov	r1, r4
	bl	_ZNSt17_Nested_exceptionISt13runtime_errorEC2EOS0_
	ldr	r1, .LCPI7_0
	ldr	r2, .LCPI7_1
.LPC7_0:
	add	r1, pc, r1
.LPC7_1:
	add	r2, pc, r2
	bl	__cxa_throw
	.p2align	2
@ %bb.1:
.LCPI7_0:
	.long	_ZTISt17_Nested_exceptionISt13runtime_errorE-(.LPC7_0+8)
.LCPI7_1:
	.long	_ZNSt17_Nested_exceptionISt13runtime_errorED2Ev-(.LPC7_1+8)
.Lfunc_end7:
	.size	_ZSt17throw_with_nestedISt13runtime_errorEvOT_, .Lfunc_end7-_ZSt17throw_with_nestedISt13runtime_errorEvOT_
	.fnend
                                        @ -- End function
	.section	.text._ZSt17rethrow_if_nestedISt9exceptionEvRKT_,"axG",%progbits,_ZSt17rethrow_if_nestedISt9exceptionEvRKT_,comdat
	.weak	_ZSt17rethrow_if_nestedISt9exceptionEvRKT_ @ -- Begin function _ZSt17rethrow_if_nestedISt9exceptionEvRKT_
	.p2align	2
	.type	_ZSt17rethrow_if_nestedISt9exceptionEvRKT_,%function
	.code	32                              @ @_ZSt17rethrow_if_nestedISt9exceptionEvRKT_
_ZSt17rethrow_if_nestedISt9exceptionEvRKT_:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	ldr	r1, .LCPI8_0
	mvn	r3, #1
.LPC8_0:
	ldr	r1, [pc, r1]
	ldr	r2, .LCPI8_1
.LPC8_1:
	ldr	r2, [pc, r2]
	bl	__dynamic_cast
	cmp	r0, #0
	popeq	{r11, pc}
.LBB8_1:
	bl	_ZNKSt16nested_exception14rethrow_nestedEv
	.p2align	2
@ %bb.2:
.LCPI8_0:
.Ltmp195:
	.long	_ZTISt9exception(GOT_PREL)-((.LPC8_0+8)-.Ltmp195)
.LCPI8_1:
.Ltmp196:
	.long	_ZTISt16nested_exception(GOT_PREL)-((.LPC8_1+8)-.Ltmp196)
.Lfunc_end8:
	.size	_ZSt17rethrow_if_nestedISt9exceptionEvRKT_, .Lfunc_end8-_ZSt17rethrow_if_nestedISt9exceptionEvRKT_
	.fnend
                                        @ -- End function
	.section	.text._ZN1CD2Ev,"axG",%progbits,_ZN1CD2Ev,comdat
	.weak	_ZN1CD2Ev                       @ -- Begin function _ZN1CD2Ev
	.p2align	2
	.type	_ZN1CD2Ev,%function
	.code	32                              @ @_ZN1CD2Ev
_ZN1CD2Ev:
	.fnstart
@ %bb.0:
	bx	lr
.Lfunc_end9:
	.size	_ZN1CD2Ev, .Lfunc_end9-_ZN1CD2Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.text
	.p2align	2                               @ -- Begin function _ZZ4mainENK4$_23clEv
	.type	_ZZ4mainENK4$_23clEv,%function
	.code	32                              @ @"_ZZ4mainENK4$_23clEv"
_ZZ4mainENK4$_23clEv:
.Lfunc_begin5:
	.fnstart
@ %bb.0:
	ldr	r0, .LCPI10_0
	ldr	r1, .LCPI10_1
.LPC10_0:
	add	r0, pc, r0
.LPC10_1:
	add	r1, pc, r1
	bl	printf
	mov	r0, #4
	bl	__cxa_allocate_exception
	mov	r1, #1
	str	r1, [r0]
.Ltmp162:
	ldr	r1, .LCPI10_2
	mov	r2, #0
.LPC10_2:
	ldr	r1, [pc, r1]
	bl	__cxa_throw
.Ltmp163:
@ %bb.1:
.LBB10_2:
.Ltmp164:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.3:
.LCPI10_0:
	.long	.L.str.36-(.LPC10_0+8)
.LCPI10_1:
	.long	.L.str.39-(.LPC10_1+8)
.LCPI10_2:
.Ltmp197:
	.long	_ZTIi(GOT_PREL)-((.LPC10_2+8)-.Ltmp197)
.Lfunc_end10:
	.size	_ZZ4mainENK4$_23clEv, .Lfunc_end10-_ZZ4mainENK4$_23clEv
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table10:
.Lexception5:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase2-.Lttbaseref2
.Lttbaseref2:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end5-.Lcst_begin5
.Lcst_begin5:
	.uleb128 .Lfunc_begin5-.Lfunc_begin5    @ >> Call Site 1 <<
	.uleb128 .Ltmp162-.Lfunc_begin5         @   Call between .Lfunc_begin5 and .Ltmp162
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp162-.Lfunc_begin5         @ >> Call Site 2 <<
	.uleb128 .Ltmp163-.Ltmp162              @   Call between .Ltmp162 and .Ltmp163
	.uleb128 .Ltmp164-.Lfunc_begin5         @     jumps to .Ltmp164
	.byte	1                               @   On action: 1
.Lcst_end5:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase2:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZN5WorseD0Ev,"axG",%progbits,_ZN5WorseD0Ev,comdat
	.weak	_ZN5WorseD0Ev                   @ -- Begin function _ZN5WorseD0Ev
	.p2align	2
	.type	_ZN5WorseD0Ev,%function
	.code	32                              @ @_ZN5WorseD0Ev
_ZN5WorseD0Ev:
	.fnstart
@ %bb.0:
	b	_ZdlPv
.Lfunc_end11:
	.size	_ZN5WorseD0Ev, .Lfunc_end11-_ZN5WorseD0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZN1CD0Ev,"axG",%progbits,_ZN1CD0Ev,comdat
	.weak	_ZN1CD0Ev                       @ -- Begin function _ZN1CD0Ev
	.p2align	2
	.type	_ZN1CD0Ev,%function
	.code	32                              @ @_ZN1CD0Ev
_ZN1CD0Ev:
	.fnstart
@ %bb.0:
	b	_ZdlPv
.Lfunc_end12:
	.size	_ZN1CD0Ev, .Lfunc_end12-_ZN1CD0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZThn8_N1CD1Ev,"axG",%progbits,_ZThn8_N1CD1Ev,comdat
	.weak	_ZThn8_N1CD1Ev                  @ -- Begin function _ZThn8_N1CD1Ev
	.p2align	2
	.type	_ZThn8_N1CD1Ev,%function
	.code	32                              @ @_ZThn8_N1CD1Ev
_ZThn8_N1CD1Ev:
	.fnstart
@ %bb.0:
	bx	lr
.Lfunc_end13:
	.size	_ZThn8_N1CD1Ev, .Lfunc_end13-_ZThn8_N1CD1Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZThn8_N1CD0Ev,"axG",%progbits,_ZThn8_N1CD0Ev,comdat
	.weak	_ZThn8_N1CD0Ev                  @ -- Begin function _ZThn8_N1CD0Ev
	.p2align	2
	.type	_ZThn8_N1CD0Ev,%function
	.code	32                              @ @_ZThn8_N1CD0Ev
_ZThn8_N1CD0Ev:
	.fnstart
@ %bb.0:
	sub	r0, r0, #8
	b	_ZdlPv
.Lfunc_end14:
	.size	_ZThn8_N1CD0Ev, .Lfunc_end14-_ZThn8_N1CD0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.text
	.p2align	2                               @ -- Begin function _ZZ4mainEN4$_228__invokeEv
	.type	_ZZ4mainEN4$_228__invokeEv,%function
	.code	32                              @ @"_ZZ4mainEN4$_228__invokeEv"
_ZZ4mainEN4$_228__invokeEv:
	.fnstart
@ %bb.0:
	ldr	r0, .LCPI15_0
.LPC15_0:
	add	r0, pc, r0
	bl	puts
	ldr	r0, .LCPI15_1
.LPC15_1:
	ldr	r0, [pc, r0]
	ldr	r0, [r0]
	bl	fflush
	mov	r0, #3
	bl	_Exit
	.p2align	2
@ %bb.1:
.LCPI15_0:
	.long	.Lstr-(.LPC15_0+8)
.LCPI15_1:
.Ltmp198:
	.long	stdout(GOT_PREL)-((.LPC15_1+8)-.Ltmp198)
.Lfunc_end15:
	.size	_ZZ4mainEN4$_228__invokeEv, .Lfunc_end15-_ZZ4mainEN4$_228__invokeEv
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZN1DD1Ev,"axG",%progbits,_ZN1DD1Ev,comdat
	.weak	_ZN1DD1Ev                       @ -- Begin function _ZN1DD1Ev
	.p2align	2
	.type	_ZN1DD1Ev,%function
	.code	32                              @ @_ZN1DD1Ev
_ZN1DD1Ev:
	.fnstart
@ %bb.0:
	bx	lr
.Lfunc_end16:
	.size	_ZN1DD1Ev, .Lfunc_end16-_ZN1DD1Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZN1DD0Ev,"axG",%progbits,_ZN1DD0Ev,comdat
	.weak	_ZN1DD0Ev                       @ -- Begin function _ZN1DD0Ev
	.p2align	2
	.type	_ZN1DD0Ev,%function
	.code	32                              @ @_ZN1DD0Ev
_ZN1DD0Ev:
	.fnstart
@ %bb.0:
	b	_ZdlPv
.Lfunc_end17:
	.size	_ZN1DD0Ev, .Lfunc_end17-_ZN1DD0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZThn8_N1DD1Ev,"axG",%progbits,_ZThn8_N1DD1Ev,comdat
	.weak	_ZThn8_N1DD1Ev                  @ -- Begin function _ZThn8_N1DD1Ev
	.p2align	2
	.type	_ZThn8_N1DD1Ev,%function
	.code	32                              @ @_ZThn8_N1DD1Ev
_ZThn8_N1DD1Ev:
	.fnstart
@ %bb.0:
	bx	lr
.Lfunc_end18:
	.size	_ZThn8_N1DD1Ev, .Lfunc_end18-_ZThn8_N1DD1Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZThn8_N1DD0Ev,"axG",%progbits,_ZThn8_N1DD0Ev,comdat
	.weak	_ZThn8_N1DD0Ev                  @ -- Begin function _ZThn8_N1DD0Ev
	.p2align	2
	.type	_ZThn8_N1DD0Ev,%function
	.code	32                              @ @_ZThn8_N1DD0Ev
_ZThn8_N1DD0Ev:
	.fnstart
@ %bb.0:
	sub	r0, r0, #8
	b	_ZdlPv
.Lfunc_end19:
	.size	_ZThn8_N1DD0Ev, .Lfunc_end19-_ZThn8_N1DD0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZTv0_n12_N1DD1Ev,"axG",%progbits,_ZTv0_n12_N1DD1Ev,comdat
	.weak	_ZTv0_n12_N1DD1Ev               @ -- Begin function _ZTv0_n12_N1DD1Ev
	.p2align	2
	.type	_ZTv0_n12_N1DD1Ev,%function
	.code	32                              @ @_ZTv0_n12_N1DD1Ev
_ZTv0_n12_N1DD1Ev:
	.fnstart
@ %bb.0:
	bx	lr
.Lfunc_end20:
	.size	_ZTv0_n12_N1DD1Ev, .Lfunc_end20-_ZTv0_n12_N1DD1Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZTv0_n12_N1DD0Ev,"axG",%progbits,_ZTv0_n12_N1DD0Ev,comdat
	.weak	_ZTv0_n12_N1DD0Ev               @ -- Begin function _ZTv0_n12_N1DD0Ev
	.p2align	2
	.type	_ZTv0_n12_N1DD0Ev,%function
	.code	32                              @ @_ZTv0_n12_N1DD0Ev
_ZTv0_n12_N1DD0Ev:
	.fnstart
@ %bb.0:
	ldr	r1, [r0]
	ldr	r1, [r1, #-12]
	add	r0, r0, r1
	b	_ZdlPv
.Lfunc_end21:
	.size	_ZTv0_n12_N1DD0Ev, .Lfunc_end21-_ZTv0_n12_N1DD0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZN1PD0Ev,"axG",%progbits,_ZN1PD0Ev,comdat
	.weak	_ZN1PD0Ev                       @ -- Begin function _ZN1PD0Ev
	.p2align	2
	.type	_ZN1PD0Ev,%function
	.code	32                              @ @_ZN1PD0Ev
_ZN1PD0Ev:
	.fnstart
@ %bb.0:
	b	_ZdlPv
.Lfunc_end22:
	.size	_ZN1PD0Ev, .Lfunc_end22-_ZN1PD0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZN3AmbD2Ev,"axG",%progbits,_ZN3AmbD2Ev,comdat
	.weak	_ZN3AmbD2Ev                     @ -- Begin function _ZN3AmbD2Ev
	.p2align	2
	.type	_ZN3AmbD2Ev,%function
	.code	32                              @ @_ZN3AmbD2Ev
_ZN3AmbD2Ev:
	.fnstart
@ %bb.0:
	bx	lr
.Lfunc_end23:
	.size	_ZN3AmbD2Ev, .Lfunc_end23-_ZN3AmbD2Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZN3AmbD0Ev,"axG",%progbits,_ZN3AmbD0Ev,comdat
	.weak	_ZN3AmbD0Ev                     @ -- Begin function _ZN3AmbD0Ev
	.p2align	2
	.type	_ZN3AmbD0Ev,%function
	.code	32                              @ @_ZN3AmbD0Ev
_ZN3AmbD0Ev:
	.fnstart
@ %bb.0:
	b	_ZdlPv
.Lfunc_end24:
	.size	_ZN3AmbD0Ev, .Lfunc_end24-_ZN3AmbD0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZThn8_N3AmbD1Ev,"axG",%progbits,_ZThn8_N3AmbD1Ev,comdat
	.weak	_ZThn8_N3AmbD1Ev                @ -- Begin function _ZThn8_N3AmbD1Ev
	.p2align	2
	.type	_ZThn8_N3AmbD1Ev,%function
	.code	32                              @ @_ZThn8_N3AmbD1Ev
_ZThn8_N3AmbD1Ev:
	.fnstart
@ %bb.0:
	bx	lr
.Lfunc_end25:
	.size	_ZThn8_N3AmbD1Ev, .Lfunc_end25-_ZThn8_N3AmbD1Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZThn8_N3AmbD0Ev,"axG",%progbits,_ZThn8_N3AmbD0Ev,comdat
	.weak	_ZThn8_N3AmbD0Ev                @ -- Begin function _ZThn8_N3AmbD0Ev
	.p2align	2
	.type	_ZThn8_N3AmbD0Ev,%function
	.code	32                              @ @_ZThn8_N3AmbD0Ev
_ZThn8_N3AmbD0Ev:
	.fnstart
@ %bb.0:
	sub	r0, r0, #8
	b	_ZdlPv
.Lfunc_end26:
	.size	_ZThn8_N3AmbD0Ev, .Lfunc_end26-_ZThn8_N3AmbD0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZN1AD2Ev,"axG",%progbits,_ZN1AD2Ev,comdat
	.weak	_ZN1AD2Ev                       @ -- Begin function _ZN1AD2Ev
	.p2align	2
	.type	_ZN1AD2Ev,%function
	.code	32                              @ @_ZN1AD2Ev
_ZN1AD2Ev:
	.fnstart
@ %bb.0:
	bx	lr
.Lfunc_end27:
	.size	_ZN1AD2Ev, .Lfunc_end27-_ZN1AD2Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZN4DtorD2Ev,"axG",%progbits,_ZN4DtorD2Ev,comdat
	.weak	_ZN4DtorD2Ev                    @ -- Begin function _ZN4DtorD2Ev
	.p2align	2
	.type	_ZN4DtorD2Ev,%function
	.code	32                              @ @_ZN4DtorD2Ev
_ZN4DtorD2Ev:
.Lfunc_begin6:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r4, r0
	bl	_ZSt19uncaught_exceptionsv
	mov	r1, r0
	ldr	r0, .LCPI28_0
.LPC28_0:
	add	r0, pc, r0
	bl	printf
	mov	r0, #4
	bl	__cxa_allocate_exception
	mov	r1, #3
	str	r1, [r0]
.Ltmp165:
	ldr	r1, .LCPI28_1
	mov	r2, #0
.LPC28_1:
	ldr	r1, [pc, r1]
	bl	__cxa_throw
.Ltmp166:
@ %bb.1:
.LBB28_2:
.Ltmp167:
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r0, .LCPI28_2
.LPC28_2:
	add	r0, pc, r0
	bl	printf
	bl	__cxa_end_catch
	mov	r0, r4
	pop	{r4, pc}
	.p2align	2
@ %bb.3:
.LCPI28_0:
	.long	.L.str.54-(.LPC28_0+8)
.LCPI28_1:
.Ltmp199:
	.long	_ZTIi(GOT_PREL)-((.LPC28_1+8)-.Ltmp199)
.LCPI28_2:
	.long	.L.str.55-(.LPC28_2+8)
.Lfunc_end28:
	.size	_ZN4DtorD2Ev, .Lfunc_end28-_ZN4DtorD2Ev
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table28:
.Lexception6:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase3-.Lttbaseref3
.Lttbaseref3:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end6-.Lcst_begin6
.Lcst_begin6:
	.uleb128 .Lfunc_begin6-.Lfunc_begin6    @ >> Call Site 1 <<
	.uleb128 .Ltmp165-.Lfunc_begin6         @   Call between .Lfunc_begin6 and .Ltmp165
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp165-.Lfunc_begin6         @ >> Call Site 2 <<
	.uleb128 .Ltmp166-.Ltmp165              @   Call between .Ltmp165 and .Ltmp166
	.uleb128 .Ltmp167-.Lfunc_begin6         @     jumps to .Ltmp167
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp166-.Lfunc_begin6         @ >> Call Site 3 <<
	.uleb128 .Lfunc_end28-.Ltmp166          @   Call between .Ltmp166 and .Lfunc_end28
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end6:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	_ZTIi(target2)                  @ TypeInfo 1
.Lttbase3:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt15__exception_ptr12__dest_thunkIiEEvPv,"axG",%progbits,_ZNSt15__exception_ptr12__dest_thunkIiEEvPv,comdat
	.weak	_ZNSt15__exception_ptr12__dest_thunkIiEEvPv @ -- Begin function _ZNSt15__exception_ptr12__dest_thunkIiEEvPv
	.p2align	2
	.type	_ZNSt15__exception_ptr12__dest_thunkIiEEvPv,%function
	.code	32                              @ @_ZNSt15__exception_ptr12__dest_thunkIiEEvPv
_ZNSt15__exception_ptr12__dest_thunkIiEEvPv:
	.fnstart
@ %bb.0:
	bx	lr
.Lfunc_end29:
	.size	_ZNSt15__exception_ptr12__dest_thunkIiEEvPv, .Lfunc_end29-_ZNSt15__exception_ptr12__dest_thunkIiEEvPv
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNSt17_Nested_exceptionISt13runtime_errorEC2EOS0_,"axG",%progbits,_ZNSt17_Nested_exceptionISt13runtime_errorEC2EOS0_,comdat
	.weak	_ZNSt17_Nested_exceptionISt13runtime_errorEC2EOS0_ @ -- Begin function _ZNSt17_Nested_exceptionISt13runtime_errorEC2EOS0_
	.p2align	2
	.type	_ZNSt17_Nested_exceptionISt13runtime_errorEC2EOS0_,%function
	.code	32                              @ @_ZNSt17_Nested_exceptionISt13runtime_errorEC2EOS0_
_ZNSt17_Nested_exceptionISt13runtime_errorEC2EOS0_:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r4, r0
	bl	_ZNSt13runtime_errorC2EOS_
	ldr	r0, .LCPI30_0
.LPC30_0:
	ldr	r0, [pc, r0]
	add	r0, r0, #8
	str	r0, [r4, #8]
	add	r0, r4, #12
	bl	_ZSt17current_exceptionv
	ldr	r0, .LCPI30_1
.LPC30_1:
	add	r0, pc, r0
	add	r1, r0, #28
	add	r0, r0, #8
	str	r0, [r4]
	mov	r0, r4
	str	r1, [r4, #8]
	pop	{r4, pc}
	.p2align	2
@ %bb.1:
.LCPI30_0:
.Ltmp200:
	.long	_ZTVSt16nested_exception(GOT_PREL)-((.LPC30_0+8)-.Ltmp200)
.LCPI30_1:
	.long	_ZTVSt17_Nested_exceptionISt13runtime_errorE-(.LPC30_1+8)
.Lfunc_end30:
	.size	_ZNSt17_Nested_exceptionISt13runtime_errorEC2EOS0_, .Lfunc_end30-_ZNSt17_Nested_exceptionISt13runtime_errorEC2EOS0_
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNSt17_Nested_exceptionISt13runtime_errorED2Ev,"axG",%progbits,_ZNSt17_Nested_exceptionISt13runtime_errorED2Ev,comdat
	.weak	_ZNSt17_Nested_exceptionISt13runtime_errorED2Ev @ -- Begin function _ZNSt17_Nested_exceptionISt13runtime_errorED2Ev
	.p2align	2
	.type	_ZNSt17_Nested_exceptionISt13runtime_errorED2Ev,%function
	.code	32                              @ @_ZNSt17_Nested_exceptionISt13runtime_errorED2Ev
_ZNSt17_Nested_exceptionISt13runtime_errorED2Ev:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r4, r0
	add	r0, r0, #8
	bl	_ZNSt16nested_exceptionD2Ev
	mov	r0, r4
	pop	{r4, lr}
	b	_ZNSt13runtime_errorD2Ev
.Lfunc_end31:
	.size	_ZNSt17_Nested_exceptionISt13runtime_errorED2Ev, .Lfunc_end31-_ZNSt17_Nested_exceptionISt13runtime_errorED2Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNSt17_Nested_exceptionISt13runtime_errorED0Ev,"axG",%progbits,_ZNSt17_Nested_exceptionISt13runtime_errorED0Ev,comdat
	.weak	_ZNSt17_Nested_exceptionISt13runtime_errorED0Ev @ -- Begin function _ZNSt17_Nested_exceptionISt13runtime_errorED0Ev
	.p2align	2
	.type	_ZNSt17_Nested_exceptionISt13runtime_errorED0Ev,%function
	.code	32                              @ @_ZNSt17_Nested_exceptionISt13runtime_errorED0Ev
_ZNSt17_Nested_exceptionISt13runtime_errorED0Ev:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r4, r0
	add	r0, r0, #8
	bl	_ZNSt16nested_exceptionD2Ev
	mov	r0, r4
	bl	_ZNSt13runtime_errorD2Ev
	pop	{r4, lr}
	b	_ZdlPv
.Lfunc_end32:
	.size	_ZNSt17_Nested_exceptionISt13runtime_errorED0Ev, .Lfunc_end32-_ZNSt17_Nested_exceptionISt13runtime_errorED0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZThn8_NSt17_Nested_exceptionISt13runtime_errorED1Ev,"axG",%progbits,_ZThn8_NSt17_Nested_exceptionISt13runtime_errorED1Ev,comdat
	.weak	_ZThn8_NSt17_Nested_exceptionISt13runtime_errorED1Ev @ -- Begin function _ZThn8_NSt17_Nested_exceptionISt13runtime_errorED1Ev
	.p2align	2
	.type	_ZThn8_NSt17_Nested_exceptionISt13runtime_errorED1Ev,%function
	.code	32                              @ @_ZThn8_NSt17_Nested_exceptionISt13runtime_errorED1Ev
_ZThn8_NSt17_Nested_exceptionISt13runtime_errorED1Ev:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	bl	_ZNSt16nested_exceptionD2Ev
	sub	r0, r0, #8
	pop	{r11, lr}
	b	_ZNSt13runtime_errorD2Ev
.Lfunc_end33:
	.size	_ZThn8_NSt17_Nested_exceptionISt13runtime_errorED1Ev, .Lfunc_end33-_ZThn8_NSt17_Nested_exceptionISt13runtime_errorED1Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZThn8_NSt17_Nested_exceptionISt13runtime_errorED0Ev,"axG",%progbits,_ZThn8_NSt17_Nested_exceptionISt13runtime_errorED0Ev,comdat
	.weak	_ZThn8_NSt17_Nested_exceptionISt13runtime_errorED0Ev @ -- Begin function _ZThn8_NSt17_Nested_exceptionISt13runtime_errorED0Ev
	.p2align	2
	.type	_ZThn8_NSt17_Nested_exceptionISt13runtime_errorED0Ev,%function
	.code	32                              @ @_ZThn8_NSt17_Nested_exceptionISt13runtime_errorED0Ev
_ZThn8_NSt17_Nested_exceptionISt13runtime_errorED0Ev:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	bl	_ZNSt16nested_exceptionD2Ev
	sub	r0, r0, #8
	bl	_ZNSt13runtime_errorD2Ev
	pop	{r11, lr}
	b	_ZdlPv
.Lfunc_end34:
	.size	_ZThn8_NSt17_Nested_exceptionISt13runtime_errorED0Ev, .Lfunc_end34-_ZThn8_NSt17_Nested_exceptionISt13runtime_errorED0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNKSt16nested_exception14rethrow_nestedEv,"axG",%progbits,_ZNKSt16nested_exception14rethrow_nestedEv,comdat
	.weak	_ZNKSt16nested_exception14rethrow_nestedEv @ -- Begin function _ZNKSt16nested_exception14rethrow_nestedEv
	.p2align	2
	.type	_ZNKSt16nested_exception14rethrow_nestedEv,%function
	.code	32                              @ @_ZNKSt16nested_exception14rethrow_nestedEv
_ZNKSt16nested_exception14rethrow_nestedEv:
.Lfunc_begin7:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	.pad	#8
	sub	sp, sp, #8
	ldr	r0, [r0, #4]
	cmp	r0, #0
	bne	.LBB35_2
@ %bb.1:
	bl	_ZSt9terminatev
.LBB35_2:
	add	r4, sp, #4
	str	r0, [sp, #4]
	mov	r0, r4
	bl	_ZNSt15__exception_ptr13exception_ptr9_M_addrefEv
.Ltmp168:
	mov	r0, r4
	bl	_ZSt17rethrow_exceptionNSt15__exception_ptr13exception_ptrE
.Ltmp169:
@ %bb.3:
.LBB35_4:
.Ltmp170:
	ldr	r0, [sp, #4]
	cmp	r0, #0
	beq	.LBB35_6
@ %bb.5:
	add	r0, sp, #4
	bl	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
.LBB35_6:
	bl	__cxa_end_cleanup
.Lfunc_end35:
	.size	_ZNKSt16nested_exception14rethrow_nestedEv, .Lfunc_end35-_ZNKSt16nested_exception14rethrow_nestedEv
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table35:
.Lexception7:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end7-.Lcst_begin7
.Lcst_begin7:
	.uleb128 .Lfunc_begin7-.Lfunc_begin7    @ >> Call Site 1 <<
	.uleb128 .Ltmp168-.Lfunc_begin7         @   Call between .Lfunc_begin7 and .Ltmp168
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp168-.Lfunc_begin7         @ >> Call Site 2 <<
	.uleb128 .Ltmp169-.Ltmp168              @   Call between .Ltmp168 and .Ltmp169
	.uleb128 .Ltmp170-.Lfunc_begin7         @     jumps to .Ltmp170
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp169-.Lfunc_begin7         @ >> Call Site 3 <<
	.uleb128 .Lfunc_end35-.Ltmp169          @   Call between .Ltmp169 and .Lfunc_end35
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end7:
	.p2align	2
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"d"
	.size	.L.str, 2

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"run"
	.size	.L.str.1, 4

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"k %g q %lld "
	.size	.L.str.2, 13

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"c"
	.size	.L.str.3, 2

	.type	_ZTS5Worse,%object              @ @_ZTS5Worse
	.section	.rodata._ZTS5Worse,"aG",%progbits,_ZTS5Worse,comdat
	.weak	_ZTS5Worse
_ZTS5Worse:
	.asciz	"5Worse"
	.size	_ZTS5Worse, 7

	.type	_ZTS5Fault,%object              @ @_ZTS5Fault
	.section	.rodata._ZTS5Fault,"aG",%progbits,_ZTS5Fault,comdat
	.weak	_ZTS5Fault
_ZTS5Fault:
	.asciz	"5Fault"
	.size	_ZTS5Fault, 7

	.type	_ZTI5Fault,%object              @ @_ZTI5Fault
	.section	.data.rel.ro._ZTI5Fault,"awG",%progbits,_ZTI5Fault,comdat
	.weak	_ZTI5Fault
	.p2align	2, 0x0
_ZTI5Fault:
	.long	_ZTVN10__cxxabiv117__class_type_infoE+8
	.long	_ZTS5Fault
	.size	_ZTI5Fault, 8

	.type	_ZTI5Worse,%object              @ @_ZTI5Worse
	.section	.data.rel.ro._ZTI5Worse,"awG",%progbits,_ZTI5Worse,comdat
	.weak	_ZTI5Worse
	.p2align	2, 0x0
_ZTI5Worse:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTS5Worse
	.long	_ZTI5Fault
	.size	_ZTI5Worse, 12

	.type	.L.str.4,%object                @ @.str.4
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.4:
	.asciz	"fault %d\n"
	.size	.L.str.4, 10

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"climb"
	.size	.L.str.5, 6

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"B in C"
	.size	.L.str.6, 7

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"virt"
	.size	.L.str.7, 5

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"private"
	.size	.L.str.8, 8

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"ambiguous"
	.size	.L.str.9, 10

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"ptr"
	.size	.L.str.10, 4

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	"cstr"
	.size	.L.str.11, 5

	.type	.L.str.12,%object               @ @.str.12
.L.str.12:
	.asciz	"null"
	.size	.L.str.12, 5

	.type	.L.str.13,%object               @ @.str.13
.L.str.13:
	.asciz	"long"
	.size	.L.str.13, 5

	.type	.L.str.14,%object               @ @.str.14
.L.str.14:
	.asciz	"enum"
	.size	.L.str.14, 5

	.type	.L.str.15,%object               @ @.str.15
.L.str.15:
	.asciz	"X"
	.size	.L.str.15, 2

	.type	.L.str.16,%object               @ @.str.16
.L.str.16:
	.asciz	"deep"
	.size	.L.str.16, 5

	.type	.L.str.17,%object               @ @.str.17
.L.str.17:
	.asciz	"ctor"
	.size	.L.str.17, 5

	.type	.L.str.18,%object               @ @.str.18
.L.str.18:
	.asciz	"std"
	.size	.L.str.18, 4

	.type	.L.str.19,%object               @ @.str.19
.L.str.19:
	.asciz	"dtor"
	.size	.L.str.19, 5

	.type	.L.str.20,%object               @ @.str.20
.L.str.20:
	.asciz	"rethrow"
	.size	.L.str.20, 8

	.type	.L.str.21,%object               @ @.str.21
.L.str.21:
	.asciz	"nested"
	.size	.L.str.21, 7

	.type	.L.str.22,%object               @ @.str.22
.L.str.22:
	.asciz	"new"
	.size	.L.str.22, 4

	.type	.L.str.23,%object               @ @.str.23
.L.str.23:
	.asciz	"cast"
	.size	.L.str.23, 5

	.type	.L.str.24,%object               @ @.str.24
.L.str.24:
	.asciz	"typeid"
	.size	.L.str.24, 7

	.type	.L.str.25,%object               @ @.str.25
.L.str.25:
	.asciz	"%d\n"
	.size	.L.str.25, 4

	.type	.L.str.26,%object               @ @.str.26
.L.str.26:
	.asciz	"oor"
	.size	.L.str.26, 4

	.type	.L.str.27,%object               @ @.str.27
.L.str.27:
	.asciz	"eptr"
	.size	.L.str.27, 5

	.type	.L.str.28,%object               @ @.str.28
.L.str.28:
	.asciz	"make"
	.size	.L.str.28, 5

	.type	.L.str.29,%object               @ @.str.29
.L.str.29:
	.asciz	"inner"
	.size	.L.str.29, 6

	.type	.L.str.30,%object               @ @.str.30
.L.str.30:
	.asciz	"outer"
	.size	.L.str.30, 6

	.type	.L.str.31,%object               @ @.str.31
.L.str.31:
	.asciz	"%s <- "
	.size	.L.str.31, 7

	.type	_ZTS1A,%object                  @ @_ZTS1A
	.section	.rodata._ZTS1A,"aG",%progbits,_ZTS1A,comdat
	.weak	_ZTS1A
_ZTS1A:
	.asciz	"1A"
	.size	_ZTS1A, 3

	.type	_ZTI1A,%object                  @ @_ZTI1A
	.section	.data.rel.ro._ZTI1A,"awG",%progbits,_ZTI1A,comdat
	.weak	_ZTI1A
	.p2align	2, 0x0
_ZTI1A:
	.long	_ZTVN10__cxxabiv117__class_type_infoE+8
	.long	_ZTS1A
	.size	_ZTI1A, 8

	.type	_ZTS1C,%object                  @ @_ZTS1C
	.section	.rodata._ZTS1C,"aG",%progbits,_ZTS1C,comdat
	.weak	_ZTS1C
_ZTS1C:
	.asciz	"1C"
	.size	_ZTS1C, 3

	.type	_ZTS1B,%object                  @ @_ZTS1B
	.section	.rodata._ZTS1B,"aG",%progbits,_ZTS1B,comdat
	.weak	_ZTS1B
_ZTS1B:
	.asciz	"1B"
	.size	_ZTS1B, 3

	.type	_ZTI1B,%object                  @ @_ZTI1B
	.section	.data.rel.ro._ZTI1B,"awG",%progbits,_ZTI1B,comdat
	.weak	_ZTI1B
	.p2align	2, 0x0
_ZTI1B:
	.long	_ZTVN10__cxxabiv117__class_type_infoE+8
	.long	_ZTS1B
	.size	_ZTI1B, 8

	.type	_ZTI1C,%object                  @ @_ZTI1C
	.section	.data.rel.ro._ZTI1C,"awG",%progbits,_ZTI1C,comdat
	.weak	_ZTI1C
	.p2align	2, 0x0
_ZTI1C:
	.long	_ZTVN10__cxxabiv121__vmi_class_type_infoE+8
	.long	_ZTS1C
	.long	0                               @ 0x0
	.long	2                               @ 0x2
	.long	_ZTI1A
	.long	2                               @ 0x2
	.long	_ZTI1B
	.long	2050                            @ 0x802
	.size	_ZTI1C, 32

	.type	.L.str.33,%object               @ @.str.33
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.33:
	.asciz	"copy %d\n"
	.size	.L.str.33, 9

	.type	.L.str.34,%object               @ @.str.34
.L.str.34:
	.asciz	"const %d\n"
	.size	.L.str.34, 10

	.type	.L.str.35,%object               @ @.str.35
.L.str.35:
	.asciz	"left %d\n"
	.size	.L.str.35, 9

	.type	.L.str.36,%object               @ @.str.36
.L.str.36:
	.asciz	"[%s"
	.size	.L.str.36, 4

	.type	.L.str.37,%object               @ @.str.37
.L.str.37:
	.asciz	" %s]"
	.size	.L.str.37, 5

	.type	_ZTV5Worse,%object              @ @_ZTV5Worse
	.section	.data.rel.ro._ZTV5Worse,"awG",%progbits,_ZTV5Worse,comdat
	.weak	_ZTV5Worse
	.p2align	2, 0x0
_ZTV5Worse:
	.long	0
	.long	_ZTI5Worse
	.long	_ZN5FaultD2Ev
	.long	_ZN5WorseD0Ev
	.size	_ZTV5Worse, 16

	.type	_ZTV1C,%object                  @ @_ZTV1C
	.section	.data.rel.ro._ZTV1C,"awG",%progbits,_ZTV1C,comdat
	.weak	_ZTV1C
	.p2align	2, 0x0
_ZTV1C:
	.long	0
	.long	_ZTI1C
	.long	_ZN1CD2Ev
	.long	_ZN1CD0Ev
	.long	4294967288
	.long	_ZTI1C
	.long	_ZThn8_N1CD1Ev
	.long	_ZThn8_N1CD0Ev
	.size	_ZTV1C, 32

	.type	.L.str.39,%object               @ @.str.39
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.39:
	.asciz	"n"
	.size	.L.str.39, 2

	.type	.L.str.40,%object               @ @.str.40
.L.str.40:
	.asciz	"%s: "
	.size	.L.str.40, 5

	.type	.L.str.41,%object               @ @.str.41
.L.str.41:
	.asciz	"any"
	.size	.L.str.41, 4

	.type	.L.str.42,%object               @ @.str.42
.L.str.42:
	.asciz	"std %s"
	.size	.L.str.42, 7

	.type	.L.str.43,%object               @ @.str.43
.L.str.43:
	.asciz	"double %g"
	.size	.L.str.43, 10

	.type	.L.str.44,%object               @ @.str.44
.L.str.44:
	.asciz	"int %d"
	.size	.L.str.44, 7

	.type	.L.str.45,%object               @ @.str.45
.L.str.45:
	.asciz	"long %ld"
	.size	.L.str.45, 9

	.type	.L.str.46,%object               @ @.str.46
.L.str.46:
	.asciz	"ptr %d"
	.size	.L.str.46, 7

	.type	.L.str.47,%object               @ @.str.47
.L.str.47:
	.asciz	"A %d"
	.size	.L.str.47, 5

	.type	.L.str.48,%object               @ @.str.48
.L.str.48:
	.asciz	"B %d"
	.size	.L.str.48, 5

	.type	.L.str.50,%object               @ @.str.50
.L.str.50:
	.asciz	"t"
	.size	.L.str.50, 2

	.type	_ZTS1D,%object                  @ @_ZTS1D
	.section	.rodata._ZTS1D,"aG",%progbits,_ZTS1D,comdat
	.weak	_ZTS1D
_ZTS1D:
	.asciz	"1D"
	.size	_ZTS1D, 3

	.type	_ZTS1V,%object                  @ @_ZTS1V
	.section	.rodata._ZTS1V,"aG",%progbits,_ZTS1V,comdat
	.weak	_ZTS1V
_ZTS1V:
	.asciz	"1V"
	.size	_ZTS1V, 3

	.type	_ZTI1V,%object                  @ @_ZTI1V
	.section	.data.rel.ro._ZTI1V,"awG",%progbits,_ZTI1V,comdat
	.weak	_ZTI1V
	.p2align	2, 0x0
_ZTI1V:
	.long	_ZTVN10__cxxabiv121__vmi_class_type_infoE+8
	.long	_ZTS1V
	.long	0                               @ 0x0
	.long	1                               @ 0x1
	.long	_ZTI1A
	.long	4294964227                      @ 0xfffff403
	.size	_ZTI1V, 24

	.type	_ZTS1W,%object                  @ @_ZTS1W
	.section	.rodata._ZTS1W,"aG",%progbits,_ZTS1W,comdat
	.weak	_ZTS1W
_ZTS1W:
	.asciz	"1W"
	.size	_ZTS1W, 3

	.type	_ZTI1W,%object                  @ @_ZTI1W
	.section	.data.rel.ro._ZTI1W,"awG",%progbits,_ZTI1W,comdat
	.weak	_ZTI1W
	.p2align	2, 0x0
_ZTI1W:
	.long	_ZTVN10__cxxabiv121__vmi_class_type_infoE+8
	.long	_ZTS1W
	.long	0                               @ 0x0
	.long	1                               @ 0x1
	.long	_ZTI1A
	.long	4294964227                      @ 0xfffff403
	.size	_ZTI1W, 24

	.type	_ZTI1D,%object                  @ @_ZTI1D
	.section	.data.rel.ro._ZTI1D,"awG",%progbits,_ZTI1D,comdat
	.weak	_ZTI1D
	.p2align	2, 0x0
_ZTI1D:
	.long	_ZTVN10__cxxabiv121__vmi_class_type_infoE+8
	.long	_ZTS1D
	.long	2                               @ 0x2
	.long	2                               @ 0x2
	.long	_ZTI1V
	.long	2                               @ 0x2
	.long	_ZTI1W
	.long	2050                            @ 0x802
	.size	_ZTI1D, 32

	.type	_ZTV1D,%object                  @ @_ZTV1D
	.section	.data.rel.ro._ZTV1D,"awG",%progbits,_ZTV1D,comdat
	.weak	_ZTV1D
	.p2align	2, 0x0
_ZTV1D:
	.long	16
	.long	0
	.long	_ZTI1D
	.long	_ZN1DD1Ev
	.long	_ZN1DD0Ev
	.long	8
	.long	4294967288
	.long	_ZTI1D
	.long	_ZThn8_N1DD1Ev
	.long	_ZThn8_N1DD0Ev
	.long	4294967280
	.long	4294967280
	.long	_ZTI1D
	.long	_ZTv0_n12_N1DD1Ev
	.long	_ZTv0_n12_N1DD0Ev
	.size	_ZTV1D, 60

	.type	_ZTS1P,%object                  @ @_ZTS1P
	.section	.rodata._ZTS1P,"aG",%progbits,_ZTS1P,comdat
	.weak	_ZTS1P
_ZTS1P:
	.asciz	"1P"
	.size	_ZTS1P, 3

	.type	_ZTI1P,%object                  @ @_ZTI1P
	.section	.data.rel.ro._ZTI1P,"awG",%progbits,_ZTI1P,comdat
	.weak	_ZTI1P
	.p2align	2, 0x0
_ZTI1P:
	.long	_ZTVN10__cxxabiv121__vmi_class_type_infoE+8
	.long	_ZTS1P
	.long	0                               @ 0x0
	.long	1                               @ 0x1
	.long	_ZTI1A
	.long	0                               @ 0x0
	.size	_ZTI1P, 24

	.type	_ZTV1P,%object                  @ @_ZTV1P
	.section	.data.rel.ro._ZTV1P,"awG",%progbits,_ZTV1P,comdat
	.weak	_ZTV1P
	.p2align	2, 0x0
_ZTV1P:
	.long	0
	.long	_ZTI1P
	.long	_ZN1AD2Ev
	.long	_ZN1PD0Ev
	.size	_ZTV1P, 16

	.type	_ZTS3Amb,%object                @ @_ZTS3Amb
	.section	.rodata._ZTS3Amb,"aG",%progbits,_ZTS3Amb,comdat
	.weak	_ZTS3Amb
_ZTS3Amb:
	.asciz	"3Amb"
	.size	_ZTS3Amb, 5

	.type	_ZTS2AA,%object                 @ @_ZTS2AA
	.section	.rodata._ZTS2AA,"aG",%progbits,_ZTS2AA,comdat
	.weak	_ZTS2AA
_ZTS2AA:
	.asciz	"2AA"
	.size	_ZTS2AA, 4

	.type	_ZTI2AA,%object                 @ @_ZTI2AA
	.section	.data.rel.ro._ZTI2AA,"awG",%progbits,_ZTI2AA,comdat
	.weak	_ZTI2AA
	.p2align	2, 0x0
_ZTI2AA:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTS2AA
	.long	_ZTI1A
	.size	_ZTI2AA, 12

	.type	_ZTS2BB,%object                 @ @_ZTS2BB
	.section	.rodata._ZTS2BB,"aG",%progbits,_ZTS2BB,comdat
	.weak	_ZTS2BB
_ZTS2BB:
	.asciz	"2BB"
	.size	_ZTS2BB, 4

	.type	_ZTI2BB,%object                 @ @_ZTI2BB
	.section	.data.rel.ro._ZTI2BB,"awG",%progbits,_ZTI2BB,comdat
	.weak	_ZTI2BB
	.p2align	2, 0x0
_ZTI2BB:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTS2BB
	.long	_ZTI1A
	.size	_ZTI2BB, 12

	.type	_ZTI3Amb,%object                @ @_ZTI3Amb
	.section	.data.rel.ro._ZTI3Amb,"awG",%progbits,_ZTI3Amb,comdat
	.weak	_ZTI3Amb
	.p2align	2, 0x0
_ZTI3Amb:
	.long	_ZTVN10__cxxabiv121__vmi_class_type_infoE+8
	.long	_ZTS3Amb
	.long	1                               @ 0x1
	.long	2                               @ 0x2
	.long	_ZTI2AA
	.long	2                               @ 0x2
	.long	_ZTI2BB
	.long	2050                            @ 0x802
	.size	_ZTI3Amb, 32

	.type	_ZTV3Amb,%object                @ @_ZTV3Amb
	.section	.data.rel.ro._ZTV3Amb,"awG",%progbits,_ZTV3Amb,comdat
	.weak	_ZTV3Amb
	.p2align	2, 0x0
_ZTV3Amb:
	.long	0
	.long	_ZTI3Amb
	.long	_ZN3AmbD2Ev
	.long	_ZN3AmbD0Ev
	.long	4294967288
	.long	_ZTI3Amb
	.long	_ZThn8_N3AmbD1Ev
	.long	_ZThn8_N3AmbD0Ev
	.size	_ZTV3Amb, 32

	.type	_ZTSP1C,%object                 @ @_ZTSP1C
	.section	.rodata._ZTSP1C,"aG",%progbits,_ZTSP1C,comdat
	.weak	_ZTSP1C
_ZTSP1C:
	.asciz	"P1C"
	.size	_ZTSP1C, 4

	.type	_ZTIP1C,%object                 @ @_ZTIP1C
	.section	.data.rel.ro._ZTIP1C,"awG",%progbits,_ZTIP1C,comdat
	.weak	_ZTIP1C
	.p2align	2, 0x0
_ZTIP1C:
	.long	_ZTVN10__cxxabiv119__pointer_type_infoE+8
	.long	_ZTSP1C
	.long	0                               @ 0x0
	.long	_ZTI1C
	.size	_ZTIP1C, 16

	.type	.L.str.51,%object               @ @.str.51
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.51:
	.asciz	"hi"
	.size	.L.str.51, 3

	.type	_ZTS1E,%object                  @ @_ZTS1E
	.section	.rodata._ZTS1E,"aG",%progbits,_ZTS1E,comdat
	.weak	_ZTS1E
_ZTS1E:
	.asciz	"1E"
	.size	_ZTS1E, 3

	.type	_ZTI1E,%object                  @ @_ZTI1E
	.section	.data.rel.ro._ZTI1E,"awG",%progbits,_ZTI1E,comdat
	.weak	_ZTI1E
	.p2align	2, 0x0
_ZTI1E:
	.long	_ZTVN10__cxxabiv116__enum_type_infoE+8
	.long	_ZTS1E
	.size	_ZTI1E, 8

	.type	_ZTS1X,%object                  @ @_ZTS1X
	.section	.rodata._ZTS1X,"aG",%progbits,_ZTS1X,comdat
	.weak	_ZTS1X
_ZTS1X:
	.asciz	"1X"
	.size	_ZTS1X, 3

	.type	_ZTI1X,%object                  @ @_ZTI1X
	.section	.data.rel.ro._ZTI1X,"awG",%progbits,_ZTI1X,comdat
	.weak	_ZTI1X
	.p2align	2, 0x0
_ZTI1X:
	.long	_ZTVN10__cxxabiv117__class_type_infoE+8
	.long	_ZTS1X
	.size	_ZTI1X, 8

	.type	.L.str.52,%object               @ @.str.52
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.52:
	.asciz	"a"
	.size	.L.str.52, 2

	.type	.L.str.53,%object               @ @.str.53
.L.str.53:
	.asciz	"b"
	.size	.L.str.53, 2

	.type	.L.str.54,%object               @ @.str.54
.L.str.54:
	.asciz	"(un %d)"
	.size	.L.str.54, 8

	.type	.L.str.55,%object               @ @.str.55
.L.str.55:
	.asciz	"in%d"
	.size	.L.str.55, 5

	.type	.L.str.56,%object               @ @.str.56
.L.str.56:
	.asciz	"r"
	.size	.L.str.56, 2

	.type	.L.str.57,%object               @ @.str.57
.L.str.57:
	.asciz	"%d "
	.size	.L.str.57, 4

	.type	.L.str.58,%object               @ @.str.58
.L.str.58:
	.asciz	"%s "
	.size	.L.str.58, 4

	.type	_ZTSSt17_Nested_exceptionISt13runtime_errorE,%object @ @_ZTSSt17_Nested_exceptionISt13runtime_errorE
	.section	.rodata._ZTSSt17_Nested_exceptionISt13runtime_errorE,"aG",%progbits,_ZTSSt17_Nested_exceptionISt13runtime_errorE,comdat
	.weak	_ZTSSt17_Nested_exceptionISt13runtime_errorE
_ZTSSt17_Nested_exceptionISt13runtime_errorE:
	.asciz	"St17_Nested_exceptionISt13runtime_errorE"
	.size	_ZTSSt17_Nested_exceptionISt13runtime_errorE, 41

	.type	_ZTISt17_Nested_exceptionISt13runtime_errorE,%object @ @_ZTISt17_Nested_exceptionISt13runtime_errorE
	.section	.data.rel.ro._ZTISt17_Nested_exceptionISt13runtime_errorE,"awG",%progbits,_ZTISt17_Nested_exceptionISt13runtime_errorE,comdat
	.weak	_ZTISt17_Nested_exceptionISt13runtime_errorE
	.p2align	2, 0x0
_ZTISt17_Nested_exceptionISt13runtime_errorE:
	.long	_ZTVN10__cxxabiv121__vmi_class_type_infoE+8
	.long	_ZTSSt17_Nested_exceptionISt13runtime_errorE
	.long	0                               @ 0x0
	.long	2                               @ 0x2
	.long	_ZTISt13runtime_error
	.long	2                               @ 0x2
	.long	_ZTISt16nested_exception
	.long	2050                            @ 0x802
	.size	_ZTISt17_Nested_exceptionISt13runtime_errorE, 32

	.type	_ZTVSt17_Nested_exceptionISt13runtime_errorE,%object @ @_ZTVSt17_Nested_exceptionISt13runtime_errorE
	.section	.data.rel.ro._ZTVSt17_Nested_exceptionISt13runtime_errorE,"awG",%progbits,_ZTVSt17_Nested_exceptionISt13runtime_errorE,comdat
	.weak	_ZTVSt17_Nested_exceptionISt13runtime_errorE
	.p2align	2, 0x0
_ZTVSt17_Nested_exceptionISt13runtime_errorE:
	.long	0
	.long	_ZTISt17_Nested_exceptionISt13runtime_errorE
	.long	_ZNSt17_Nested_exceptionISt13runtime_errorED2Ev
	.long	_ZNSt17_Nested_exceptionISt13runtime_errorED0Ev
	.long	_ZNKSt13runtime_error4whatEv
	.long	4294967288
	.long	_ZTISt17_Nested_exceptionISt13runtime_errorE
	.long	_ZThn8_NSt17_Nested_exceptionISt13runtime_errorED1Ev
	.long	_ZThn8_NSt17_Nested_exceptionISt13runtime_errorED0Ev
	.size	_ZTVSt17_Nested_exceptionISt13runtime_errorE, 36

	.type	.Lstr,%object                   @ @str
	.section	.rodata.str1.1,"aMS",%progbits,1
.Lstr:
	.asciz	"bye"
	.size	.Lstr, 4

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym __gxx_personality_v0
	.addrsig_sym _ZZ4mainEN4$_228__invokeEv
	.addrsig_sym _ZNSt15__exception_ptr12__dest_thunkIiEEvPv
	.addrsig_sym __cxa_end_cleanup
	.addrsig_sym _ZTIi
	.addrsig_sym _ZTISt13runtime_error
	.addrsig_sym _ZTVN10__cxxabiv120__si_class_type_infoE
	.addrsig_sym _ZTS5Worse
	.addrsig_sym _ZTVN10__cxxabiv117__class_type_infoE
	.addrsig_sym _ZTS5Fault
	.addrsig_sym _ZTI5Fault
	.addrsig_sym _ZTI5Worse
	.addrsig_sym _ZTISt12out_of_range
	.addrsig_sym _ZTISt9exception
	.addrsig_sym _ZTISt11logic_error
	.addrsig_sym _ZTS1A
	.addrsig_sym _ZTI1A
	.addrsig_sym _ZTVN10__cxxabiv121__vmi_class_type_infoE
	.addrsig_sym _ZTS1C
	.addrsig_sym _ZTS1B
	.addrsig_sym _ZTI1B
	.addrsig_sym _ZTI1C
	.addrsig_sym _ZTIPKi
	.addrsig_sym _ZTIPi
	.addrsig_sym _ZTIPKv
	.addrsig_sym _ZTIl
	.addrsig_sym _ZTId
	.addrsig_sym _ZTS1D
	.addrsig_sym _ZTS1V
	.addrsig_sym _ZTI1V
	.addrsig_sym _ZTS1W
	.addrsig_sym _ZTI1W
	.addrsig_sym _ZTI1D
	.addrsig_sym _ZTS1P
	.addrsig_sym _ZTI1P
	.addrsig_sym _ZTS3Amb
	.addrsig_sym _ZTS2AA
	.addrsig_sym _ZTI2AA
	.addrsig_sym _ZTS2BB
	.addrsig_sym _ZTI2BB
	.addrsig_sym _ZTI3Amb
	.addrsig_sym _ZTVN10__cxxabiv119__pointer_type_infoE
	.addrsig_sym _ZTSP1C
	.addrsig_sym _ZTIP1C
	.addrsig_sym _ZTIPKc
	.addrsig_sym _ZTIDn
	.addrsig_sym _ZTVN10__cxxabiv116__enum_type_infoE
	.addrsig_sym _ZTS1E
	.addrsig_sym _ZTI1E
	.addrsig_sym _ZTS1X
	.addrsig_sym _ZTI1X
	.addrsig_sym _ZTISt9bad_alloc
	.addrsig_sym _ZTSSt17_Nested_exceptionISt13runtime_errorE
	.addrsig_sym _ZTISt16nested_exception
	.addrsig_sym _ZTISt17_Nested_exceptionISt13runtime_errorE
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals
