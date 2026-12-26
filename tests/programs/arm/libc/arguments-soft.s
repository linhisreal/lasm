# exit: 0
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
	.file	"arguments.cpp"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	.pad	#16
	sub	sp, sp, #16
	mov	r4, r0
	ldr	r0, .LCPI0_0
.LPC0_0:
	ldr	r0, [pc, r0]
	ldr	r2, [r0]
	ldr	r0, .LCPI0_1
	ldr	r1, .LCPI0_2
.LPC0_1:
	add	r0, pc, r0
.LPC0_2:
	add	r1, pc, r1
	bl	freopen
	ldr	r6, .LCPI0_3
	mov	r5, #0
.LPC0_3:
	add	r6, pc, r6
.LBB0_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [r6, -r5]
	bl	_ZL5wordsPKc
	sub	r5, r5, #4
	cmn	r5, #200
	bne	.LBB0_1
@ %bb.2:
	cmp	r4, #1
	ble	.LBB0_4
@ %bb.3:
	ldr	r0, .LCPI0_4
.LPC0_4:
	add	r0, pc, r0
	bl	_ZL5wordsPKc
	ldr	r0, .LCPI0_5
.LPC0_5:
	add	r0, pc, r0
	bl	getenv
	ldr	r1, .LCPI0_6
	cmp	r0, #0
.LPC0_6:
	add	r1, pc, r1
	moveq	r0, r1
	bl	puts
	b	.LBB0_5
.LBB0_4:
	ldr	r0, .LCPI0_7
.LPC0_7:
	ldr	r0, [pc, r0]
	ldr	r0, [r0]
	bl	fflush
	ldr	r0, .LCPI0_8
.LPC0_8:
	add	r0, pc, r0
	bl	unsetenv
	ldr	r1, .LCPI0_9
	mov	r0, #0
	ldr	r2, .LCPI0_10
.LPC0_9:
	add	r1, pc, r1
	str	r1, [sp, #4]
.LPC0_10:
	add	r2, pc, r2
	str	r2, [sp]
	str	r0, [sp, #8]
	ldr	r0, .LCPI0_11
	ldr	r1, .LCPI0_12
	ldr	r2, .LCPI0_13
.LPC0_11:
	add	r0, pc, r0
	ldr	r3, .LCPI0_14
.LPC0_12:
	add	r1, pc, r1
.LPC0_13:
	add	r2, pc, r2
.LPC0_14:
	add	r3, pc, r3
	bl	execl
.LBB0_5:
	mov	r0, #0
	add	sp, sp, #16
	pop	{r4, r5, r6, pc}
	.p2align	2
@ %bb.6:
.LCPI0_0:
.Ltmp0:
	.long	stderr(GOT_PREL)-((.LPC0_0+8)-.Ltmp0)
.LCPI0_1:
	.long	.L.str.50-(.LPC0_1+8)
.LCPI0_2:
	.long	.L.str.51-(.LPC0_2+8)
.LCPI0_3:
	.long	.L__const.main.all-(.LPC0_3+8)
.LCPI0_4:
	.long	.L.str.52-(.LPC0_4+8)
.LCPI0_5:
	.long	.L.str.54-(.LPC0_5+8)
.LCPI0_6:
	.long	.L.str.55-(.LPC0_6+8)
.LCPI0_7:
.Ltmp1:
	.long	stdout(GOT_PREL)-((.LPC0_7+8)-.Ltmp1)
.LCPI0_8:
	.long	.L.str.54-(.LPC0_8+8)
.LCPI0_9:
	.long	.L.str.61-(.LPC0_9+8)
.LCPI0_10:
	.long	.L.str.60-(.LPC0_10+8)
.LCPI0_11:
	.long	.L.str.56-(.LPC0_11+8)
.LCPI0_12:
	.long	.L.str.57-(.LPC0_12+8)
.LCPI0_13:
	.long	.L.str.58-(.LPC0_13+8)
.LCPI0_14:
	.long	.L.str.59-(.LPC0_14+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL5wordsPKc
	.type	_ZL5wordsPKc,%function
	.code	32                              @ @_ZL5wordsPKc
_ZL5wordsPKc:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	.pad	#16
	sub	sp, sp, #16
	mov	r5, r0
	mov	r0, #0
	str	r0, [sp, #8]
	mov	r1, sp
	str	r0, [sp, #4]
	mov	r2, #0
	str	r0, [sp]
	mov	r0, r5
	bl	wordexp
	mov	r4, r0
	ldr	r0, .LCPI1_0
	mov	r1, r5
	mov	r2, r4
.LPC1_0:
	add	r0, pc, r0
	bl	printf
	cmp	r4, #0
	bne	.LBB1_4
@ %bb.1:
	ldr	r0, [sp]
	cmp	r0, #0
	beq	.LBB1_4
@ %bb.2:
	ldr	r5, .LCPI1_1
	mov	r6, #0
.LPC1_1:
	add	r5, pc, r5
.LBB1_3:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #4]
	ldr	r1, [r0, r6, lsl #2]
	mov	r0, r5
	bl	printf
	ldr	r0, [sp]
	add	r6, r6, #1
	cmp	r6, r0
	blo	.LBB1_3
.LBB1_4:
	mov	r0, #10
	bl	putchar
	cmp	r4, #0
	beq	.LBB1_6
@ %bb.5:
	add	sp, sp, #16
	pop	{r4, r5, r6, pc}
.LBB1_6:
	mov	r0, sp
	bl	wordfree
	add	sp, sp, #16
	pop	{r4, r5, r6, pc}
	.p2align	2
@ %bb.7:
.LCPI1_0:
	.long	.L.str.62-(.LPC1_0+8)
.LCPI1_1:
	.long	.L.str.63-(.LPC1_1+8)
.Lfunc_end1:
	.size	_ZL5wordsPKc, .Lfunc_end1-_ZL5wordsPKc
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"$1"
	.size	.L.str, 3

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"$2"
	.size	.L.str.1, 3

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"$9"
	.size	.L.str.2, 3

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"$#"
	.size	.L.str.3, 3

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"$@"
	.size	.L.str.4, 3

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"$*"
	.size	.L.str.5, 3

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"\"$@\""
	.size	.L.str.6, 5

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"\"a$@b\""
	.size	.L.str.7, 7

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"${1}"
	.size	.L.str.8, 5

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"${#1}"
	.size	.L.str.9, 6

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"${#@}"
	.size	.L.str.10, 6

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	"${#*}"
	.size	.L.str.11, 6

	.type	.L.str.12,%object               @ @.str.12
.L.str.12:
	.asciz	"${##}"
	.size	.L.str.12, 6

	.type	.L.str.13,%object               @ @.str.13
.L.str.13:
	.asciz	"${2:-x}"
	.size	.L.str.13, 8

	.type	.L.str.14,%object               @ @.str.14
.L.str.14:
	.asciz	"${9:-x}"
	.size	.L.str.14, 8

	.type	.L.str.15,%object               @ @.str.15
.L.str.15:
	.asciz	"${1#o}"
	.size	.L.str.15, 7

	.type	.L.str.16,%object               @ @.str.16
.L.str.16:
	.asciz	"${@:-q}"
	.size	.L.str.16, 8

	.type	.L.str.17,%object               @ @.str.17
.L.str.17:
	.asciz	"${10}"
	.size	.L.str.17, 6

	.type	.L.str.18,%object               @ @.str.18
.L.str.18:
	.asciz	"\"${@}\""
	.size	.L.str.18, 7

	.type	.L.str.19,%object               @ @.str.19
.L.str.19:
	.asciz	"a$@b"
	.size	.L.str.19, 5

	.type	.L.str.20,%object               @ @.str.20
.L.str.20:
	.asciz	"${1:=z}"
	.size	.L.str.20, 8

	.type	.L.str.21,%object               @ @.str.21
.L.str.21:
	.asciz	"${9:=z}"
	.size	.L.str.21, 8

	.type	.L.str.22,%object               @ @.str.22
.L.str.22:
	.asciz	"${#}"
	.size	.L.str.22, 5

	.type	.L.str.23,%object               @ @.str.23
.L.str.23:
	.asciz	"${*}"
	.size	.L.str.23, 5

	.type	.L.str.24,%object               @ @.str.24
.L.str.24:
	.asciz	"${1+y}"
	.size	.L.str.24, 7

	.type	.L.str.25,%object               @ @.str.25
.L.str.25:
	.asciz	"${#9}"
	.size	.L.str.25, 6

	.type	.L.str.26,%object               @ @.str.26
.L.str.26:
	.asciz	"\"\"$9"
	.size	.L.str.26, 5

	.type	.L.str.27,%object               @ @.str.27
.L.str.27:
	.asciz	"\"$9\""
	.size	.L.str.27, 5

	.type	.L.str.28,%object               @ @.str.28
.L.str.28:
	.asciz	"${3%t*}"
	.size	.L.str.28, 8

	.type	.L.str.29,%object               @ @.str.29
.L.str.29:
	.asciz	"${@:=z}"
	.size	.L.str.29, 8

	.type	.L.str.30,%object               @ @.str.30
.L.str.30:
	.asciz	"${*=z}"
	.size	.L.str.30, 7

	.type	.L.str.31,%object               @ @.str.31
.L.str.31:
	.asciz	"${#:-x}"
	.size	.L.str.31, 8

	.type	.L.str.32,%object               @ @.str.32
.L.str.32:
	.asciz	"${#%4}"
	.size	.L.str.32, 7

	.type	.L.str.33,%object               @ @.str.33
.L.str.33:
	.asciz	"${@#o}"
	.size	.L.str.33, 7

	.type	.L.str.34,%object               @ @.str.34
.L.str.34:
	.asciz	"\"${@#o}\""
	.size	.L.str.34, 9

	.type	.L.str.35,%object               @ @.str.35
.L.str.35:
	.asciz	"\"${@:-x}\""
	.size	.L.str.35, 10

	.type	.L.str.36,%object               @ @.str.36
.L.str.36:
	.asciz	"${@%t}"
	.size	.L.str.36, 7

	.type	.L.str.37,%object               @ @.str.37
.L.str.37:
	.asciz	"${##4}"
	.size	.L.str.37, 7

	.type	.L.str.38,%object               @ @.str.38
.L.str.38:
	.asciz	"${1:?m}"
	.size	.L.str.38, 8

	.type	.L.str.39,%object               @ @.str.39
.L.str.39:
	.asciz	"${9:?m}"
	.size	.L.str.39, 8

	.type	.L.str.40,%object               @ @.str.40
.L.str.40:
	.asciz	"${@+k}"
	.size	.L.str.40, 7

	.type	.L.str.41,%object               @ @.str.41
.L.str.41:
	.asciz	"${9=q}"
	.size	.L.str.41, 7

	.type	.L.str.42,%object               @ @.str.42
.L.str.42:
	.asciz	"${09}"
	.size	.L.str.42, 6

	.type	.L.str.43,%object               @ @.str.43
.L.str.43:
	.asciz	"${01}"
	.size	.L.str.43, 6

	.type	.L.str.44,%object               @ @.str.44
.L.str.44:
	.asciz	"\"${1}\""
	.size	.L.str.44, 7

	.type	.L.str.45,%object               @ @.str.45
.L.str.45:
	.asciz	"${#1:-x}"
	.size	.L.str.45, 9

	.type	.L.str.46,%object               @ @.str.46
.L.str.46:
	.asciz	"${@:?m}"
	.size	.L.str.46, 8

	.type	.L.str.47,%object               @ @.str.47
.L.str.47:
	.asciz	"${1"
	.size	.L.str.47, 4

	.type	.L.str.48,%object               @ @.str.48
.L.str.48:
	.asciz	"${#*%x}"
	.size	.L.str.48, 8

	.type	.L.str.49,%object               @ @.str.49
.L.str.49:
	.asciz	"$1$2"
	.size	.L.str.49, 5

	.type	.L__const.main.all,%object      @ @__const.main.all
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
.L__const.main.all:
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
	.long	.L.str.15
	.long	.L.str.16
	.long	.L.str.17
	.long	.L.str.18
	.long	.L.str.19
	.long	.L.str.20
	.long	.L.str.21
	.long	.L.str.22
	.long	.L.str.23
	.long	.L.str.24
	.long	.L.str.25
	.long	.L.str.26
	.long	.L.str.27
	.long	.L.str.28
	.long	.L.str.29
	.long	.L.str.30
	.long	.L.str.31
	.long	.L.str.32
	.long	.L.str.33
	.long	.L.str.34
	.long	.L.str.35
	.long	.L.str.36
	.long	.L.str.37
	.long	.L.str.38
	.long	.L.str.39
	.long	.L.str.40
	.long	.L.str.41
	.long	.L.str.42
	.long	.L.str.43
	.long	.L.str.44
	.long	.L.str.45
	.long	.L.str.46
	.long	.L.str.47
	.long	.L.str.48
	.long	.L.str.49
	.size	.L__const.main.all, 200

	.type	.L.str.50,%object               @ @.str.50
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.50:
	.asciz	"/dev/null"
	.size	.L.str.50, 10

	.type	.L.str.51,%object               @ @.str.51
.L.str.51:
	.asciz	"w"
	.size	.L.str.51, 2

	.type	.L.str.52,%object               @ @.str.52
.L.str.52:
	.asciz	"\"$*\""
	.size	.L.str.52, 5

	.type	.L.str.54,%object               @ @.str.54
.L.str.54:
	.asciz	"9"
	.size	.L.str.54, 2

	.type	.L.str.55,%object               @ @.str.55
.L.str.55:
	.asciz	"unset"
	.size	.L.str.55, 6

	.type	.L.str.56,%object               @ @.str.56
.L.str.56:
	.asciz	"/proc/self/exe"
	.size	.L.str.56, 15

	.type	.L.str.57,%object               @ @.str.57
.L.str.57:
	.asciz	"again"
	.size	.L.str.57, 6

	.type	.L.str.58,%object               @ @.str.58
.L.str.58:
	.asciz	"one"
	.size	.L.str.58, 4

	.type	.L.str.59,%object               @ @.str.59
.L.str.59:
	.asciz	"two  words"
	.size	.L.str.59, 11

	.type	.L.str.60,%object               @ @.str.60
.L.str.60:
	.zero	1
	.size	.L.str.60, 1

	.type	.L.str.61,%object               @ @.str.61
.L.str.61:
	.asciz	"t*st"
	.size	.L.str.61, 5

	.type	.L.str.62,%object               @ @.str.62
.L.str.62:
	.asciz	"%s %d:"
	.size	.L.str.62, 7

	.type	.L.str.63,%object               @ @.str.63
.L.str.63:
	.asciz	" [%s]"
	.size	.L.str.63, 6

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals
