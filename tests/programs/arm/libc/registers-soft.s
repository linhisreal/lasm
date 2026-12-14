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
	.file	"registers.cpp"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	.pad	#288
	sub	sp, sp, #288
	add	r4, sp, #148
	mov	r7, #0
	add	r0, r4, #4
	mov	r2, #136
	mov	r1, r7
	bl	memset
	mov	r0, #4
	mov	r1, r4
	str	r0, [sp, #280]
	mov	r2, r7
	ldr	r0, .LCPI0_0
.LPC0_0:
	add	r0, pc, r0
	str	r0, [sp, #148]
	mov	r0, #11
	bl	sigaction
	add	r4, sp, #20
	mov	r0, r4
	bl	sigemptyset
	mov	r1, #10
	mov	r0, r4
	bl	sigaddset
	mov	r0, r7
	mov	r1, r4
	mov	r2, r7
	bl	sigprocmask
	ldr	r0, .LCPI0_1
	add	r8, sp, #8
	str	r7, [sp, #8]
	mov	r1, #1
.LPC0_1:
	add	r0, pc, r0
	str	r8, [r0]
	movw	r0, #0
	movt	r0, #16372
	str	r0, [sp, #12]
	ldr	r0, .LCPI0_2
.LPC0_2:
	add	r0, pc, r0
	bl	__sigsetjmp
	cmp	r0, #0
	bne	.LBB0_2
@ %bb.1:
	mov	r6, r7
	@APP
	mov	r1, #18
	mov	r2, #34
	mvn	r3, #3
	mov	r4, #16
	mov	r5, #6
	ldr	r0, [r8]
	.globl	fault_at
fault_at:
	ldr	r1, [r4]
	mov	r1, #0
	mov	r2, #0
	mov	r3, #0
	mov	r4, #0
	mov	r5, #0

	@NO_APP
.LBB0_2:
	str	r7, [sp, #4]
	add	r1, sp, #4
	ldr	r0, .LCPI0_3
.LPC0_3:
	add	r0, pc, r0
	bl	_ZL4halfPdiPi
	mov	r2, r0
	ldr	r0, [sp, #4]
	mov	r3, sp
	str	r0, [r3]
	mov	r3, r1
	ldr	r0, .LCPI0_4
.LPC0_4:
	add	r0, pc, r0
	bl	printf
	mov	r0, r7
	add	sp, sp, #288
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
	.p2align	2
@ %bb.3:
.LCPI0_0:
	.long	_ZL4lookiP9siginfo_tPv-(.LPC0_0+8)
.LCPI0_1:
	.long	_ZL5frame-(.LPC0_1+8)
.LCPI0_2:
	.long	_ZL4back-(.LPC0_2+8)
.LCPI0_3:
	.long	.L__const.main.few-(.LPC0_3+8)
.LCPI0_4:
	.long	.L.str-(.LPC0_4+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL4lookiP9siginfo_tPv
	.type	_ZL4lookiP9siginfo_tPv,%function
	.code	32                              @ @_ZL4lookiP9siginfo_tPv
_ZL4lookiP9siginfo_tPv:
	.fnstart
@ %bb.0:
	.pad	#40
	sub	sp, sp, #40
	str	r0, [sp, #36]                   @ 4-byte Spill
	mov	r5, r2
	ldr	r0, [r2, #92]
	str	r1, [sp, #28]                   @ 4-byte Spill
	str	r0, [sp, #32]                   @ 4-byte Spill
	ldr	r8, [r2, #84]
	ldr	r9, [r2, #232]
	ldr	r1, [r2, #36]
	ldr	r7, [r2, #40]
	ldr	r4, [r2, #44]
	ldr	r11, [r2, #48]
	ldr	r10, [r2, #52]
	ldr	r6, .LCPI1_0
.LPC1_0:
	add	r6, pc, r6
	mov	r0, r6
	bl	printf
	mov	r0, r6
	mov	r1, r7
	bl	printf
	mov	r0, r6
	mov	r1, r4
	bl	printf
	mov	r0, r6
	mov	r1, r11
	bl	printf
	mov	r0, r6
	mov	r1, r10
	bl	printf
	movw	r0, #45055
	mov	r1, #10
	movt	r0, #43449
	add	r0, r9, r0
	clz	r0, r0
	lsr	r4, r0, #5
	ldr	r0, [sp, #28]                   @ 4-byte Reload
	ldr	r6, [r0, #12]
	add	r0, r5, #104
	ldr	r7, .LCPI1_1
.LPC1_1:
	ldr	r7, [pc, r7]
	bl	sigismember
	sub	r1, r8, r7
	sub	r3, r7, r8
	cmp	r1, #4096
	mov	r1, #0
	movwlt	r1, #1
	cmp	r3, #4096
	mov	r3, #0
	mov	r2, #0
	movwlt	r3, #1
	and	r1, r3, r1
	movw	r3, #0
	str	r1, [sp, #12]
	movt	r3, #16388
	stm	sp, {r2, r3, r6}
	str	r0, [sp, #16]
	str	r4, [sp, #20]
	ldr	r0, .LCPI1_2
.LPC1_2:
	ldr	r0, [pc, r0]
	ldr	r1, [sp, #32]                   @ 4-byte Reload
	sub	r2, r1, r0
	ldr	r0, .LCPI1_3
	ldr	r1, [sp, #36]                   @ 4-byte Reload
.LPC1_3:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI1_4
	mov	r1, #1
.LPC1_4:
	add	r0, pc, r0
	bl	siglongjmp
	.p2align	2
@ %bb.1:
.LCPI1_0:
	.long	.L.str.1-(.LPC1_0+8)
.LCPI1_1:
	.long	_ZL5frame-(.LPC1_1+8)
.LCPI1_2:
.Ltmp0:
	.long	fault_at(GOT_PREL)-((.LPC1_2+8)-.Ltmp0)
.LCPI1_3:
	.long	.L.str.2-(.LPC1_3+8)
.LCPI1_4:
	.long	_ZL4back-(.LPC1_4+8)
.Lfunc_end1:
	.size	_ZL4lookiP9siginfo_tPv, .Lfunc_end1-_ZL4lookiP9siginfo_tPv
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL4halfPdiPi
	.type	_ZL4halfPdiPi,%function
	.code	32                              @ @_ZL4halfPdiPi
_ZL4halfPdiPi:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r11, lr}
	mov	r4, r0
	ldr	r0, [r1]
	movw	r8, #0
	mov	r2, #0
	add	r0, r0, #6
	str	r0, [r1]
	movt	r8, #16352
	ldm	r4, {r0, r1, r9}
	mov	r3, r8
	ldr	r7, [r4, #12]
	bl	__aeabi_dmul
	mov	r2, #0
	mov	r3, #0
	bl	__aeabi_dadd
	mov	r5, r0
	mov	r6, r1
	mov	r0, r9
	mov	r1, r7
	mov	r2, #0
	mov	r3, r8
	bl	__aeabi_dmul
	mov	r2, r5
	mov	r3, r6
	bl	__aeabi_dadd
	mov	r5, r0
	mov	r6, r1
	ldrd	r0, r1, [r4, #16]
	mov	r2, #0
	mov	r3, r8
	bl	__aeabi_dmul
	mov	r2, r5
	mov	r3, r6
	bl	__aeabi_dadd
	mov	r5, r0
	mov	r6, r1
	ldrd	r0, r1, [r4, #24]
	mov	r2, #0
	mov	r3, r8
	bl	__aeabi_dmul
	mov	r2, r5
	mov	r3, r6
	bl	__aeabi_dadd
	pop	{r4, r5, r6, r7, r8, r9, r11, pc}
.Lfunc_end2:
	.size	_ZL4halfPdiPi, .Lfunc_end2-_ZL4halfPdiPi
	.cantunwind
	.fnend
                                        @ -- End function
	.type	_ZL5frame,%object               @ @_ZL5frame
	.local	_ZL5frame
	.comm	_ZL5frame,4,4
	.type	_ZL4back,%object                @ @_ZL4back
	.local	_ZL4back
	.comm	_ZL4back,392,8
	.type	.L__const.main.few,%object      @ @__const.main.few
	.section	.rodata.cst32,"aM",%progbits,32
	.p2align	3, 0x0
.L__const.main.few:
	.long	0                               @ double 1
	.long	1072693248
	.long	0                               @ double 2
	.long	1073741824
	.long	0                               @ double 3
	.long	1074266112
	.long	0                               @ double 4
	.long	1074790400
	.size	.L__const.main.few, 32

	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"%g %d\n"
	.size	.L.str, 7

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"%x "
	.size	.L.str.1, 4

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"signal %d at %d float %g address %d stack %d mask %d more %d\n"
	.size	.L.str.2, 62

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym _ZL4lookiP9siginfo_tPv
	.addrsig_sym _ZL4back
	.addrsig_sym fault_at
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals
