# exit: 0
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
	.file	"written.c"
                                        @ Start of file scope inline assembly
	.code	32
	.p2align	2
	.p2align	2
	.globl	one
one:
	add	r0, r0, #1
	bx	lr
	.globl	one_end
one_end:
	.globl	two
two:
	add	r0, r0, r0
	add	r0, r0, #2
	bx	lr
	.globl	two_end
two_end:
	.globl	spin
spin:
	ldr	r1, [r0]
	dmb	ish
	cmp	r1, #0
	beq	spin
	mov	r0, r1
	bx	lr
	.globl	spin_end
spin_end:
	.globl	count
count:
	ldrex	r2, [r0]
	b	.Ltmp0
.Ltmp0:
	b	.Ltmp1
.Ltmp1:
	add	r2, r2, #1
	strex	r3, r2, [r0]
	cmp	r3, #0
	bne	count
	subs	r1, r1, #1
	bne	count
	bx	lr
	.globl	count_end
count_end:

                                        @ End of file scope inline assembly
	.globl	fixed                           @ -- Begin function fixed
	.p2align	2
	.type	fixed,%function
	.code	32                              @ @fixed
fixed:
	.fnstart
@ %bb.0:
	add	r0, r0, r0, lsl #1
	add	r0, r0, #1
	bx	lr
.Lfunc_end0:
	.size	fixed, .Lfunc_end0-fixed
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
	.save	{r4, r5, r6, r7, r8, r9, r10, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	.pad	#24
	sub	sp, sp, #24
	movw	r4, :lower16:fixed
	mov	r1, #0
	movt	r4, :upper16:fixed
	mvn	r0, #0
	str	r4, [sp, #20]
	mov	r2, #7
	strd	r0, r1, [sp]
	mov	r0, #0
	mov	r1, #4096
	mov	r3, #34
	bl	mmap
	movw	r8, :lower16:code
	bfc	r4, #0, #12
	movt	r8, :upper16:code
	mov	r1, #8192
	str	r0, [r8]
	mov	r0, r4
	mov	r2, #7
	bl	mprotect
	movw	r1, :lower16:one
	movw	r0, :lower16:one_end
	ldr	r4, [r8]
	movt	r1, :upper16:one
	movt	r0, :upper16:one_end
	sub	r5, r0, r1
	mov	r0, r4
	mov	r2, r5
	bl	memcpy
	add	r1, r4, r5
	mov	r0, r4
	bl	__clear_cache
	ldr	r0, [r8]
	movw	r1, :lower16:spin
	movw	r2, :lower16:spin_end
	movt	r1, :upper16:spin
	add	r5, r0, #256
	movt	r2, :upper16:spin_end
	sub	r4, r2, r1
	mov	r0, r5
	mov	r2, r4
	bl	memcpy
	add	r1, r5, r4
	mov	r0, r5
	bl	__clear_cache
	ldr	r0, [r8]
	movw	r1, :lower16:count
	movw	r2, :lower16:count_end
	movt	r1, :upper16:count
	add	r5, r0, #512
	movt	r2, :upper16:count_end
	sub	r4, r2, r1
	mov	r0, r5
	mov	r2, r4
	bl	memcpy
	add	r1, r5, r4
	mov	r0, r5
	bl	__clear_cache
	ldr	r1, [r8]
	movw	r3, #8193
	movt	r3, #57986
	mov	r0, r1
	ldr	r7, [r1, #516]
	ldr	r2, [r0, #512]!
	cmp	r2, r3
	add	r2, r3, #1
	streq	r2, [r0]
	cmp	r7, r3
	ldr	r7, [r1, #520]
	streq	r2, [r1, #516]
	cmp	r7, r3
	ldr	r7, [r1, #524]
	streq	r2, [r1, #520]
	cmp	r7, r3
	ldr	r7, [r1, #528]
	streq	r2, [r1, #524]
	cmp	r7, r3
	ldr	r7, [r1, #532]
	streq	r2, [r1, #528]
	cmp	r7, r3
	ldr	r7, [r1, #536]
	streq	r2, [r1, #532]
	cmp	r7, r3
	ldr	r7, [r1, #540]
	streq	r2, [r1, #536]
	cmp	r7, r3
	ldr	r7, [r1, #544]
	streq	r2, [r1, #540]
	cmp	r7, r3
	ldr	r7, [r1, #548]
	streq	r2, [r1, #544]
	cmp	r7, r3
	ldr	r7, [r1, #552]
	streq	r2, [r1, #548]
	cmp	r7, r3
	ldr	r7, [r1, #556]
	streq	r2, [r1, #552]
	cmp	r7, r3
	streq	r2, [r1, #556]
	add	r1, r1, #560
	bl	__clear_cache
	add	r4, sp, #16
	movw	r2, :lower16:waits
	movt	r2, :upper16:waits
	mov	r1, #0
	mov	r0, r4
	mov	r3, #0
	mov	r9, #0
	bl	pthread_create
	mov	r1, r0
	movw	r0, :lower16:.L.str
	movt	r0, :upper16:.L.str
	bl	printf
	bl	sched_yield
	ldr	r1, [r8]
	mov	r0, #5
	blx	r1
	ldr	r1, [sp, #20]
	mov	r5, r0
	mov	r0, #5
	blx	r1
	mov	r2, r0
	movw	r0, :lower16:.L.str.1
	movt	r0, :upper16:.L.str.1
	mov	r1, r5
	bl	printf
	movw	r5, :lower16:flag
	ldr	r0, [sp, #16]
	add	r10, sp, #8
	movt	r5, :upper16:flag
	mov	r1, #42
	str	r1, [r5]
	mov	r1, r10
	bl	pthread_join
	ldr	r1, [r8]
	mov	r0, #5
	ldr	r6, [sp, #8]
	blx	r1
	ldr	r1, [sp, #20]
	mov	r7, r0
	mov	r0, #5
	blx	r1
	mov	r3, r0
	movw	r0, :lower16:.L.str.2
	movt	r0, :upper16:.L.str.2
	mov	r1, r6
	mov	r2, r7
	bl	printf
	movw	r6, :lower16:counts
	mov	r0, r4
	movt	r6, :upper16:counts
	mov	r1, #0
	mov	r2, r6
	mov	r3, #0
	str	r9, [r5]
	bl	pthread_create
	add	r0, sp, #12
	mov	r1, #0
	mov	r2, r6
	mov	r3, #0
	bl	pthread_create
	ldr	r0, [r8]
	movw	r6, :lower16:total
	movt	r6, :upper16:total
	movw	r1, #40000
	add	r2, r0, #512
	mov	r0, r6
	blx	r2
	ldr	r0, [sp, #16]
	mov	r1, #0
	bl	pthread_join
	ldr	r0, [sp, #12]
	mov	r1, #0
	bl	pthread_join
	ldr	r1, [r6]
	movw	r0, :lower16:.L.str.3
	movt	r0, :upper16:.L.str.3
	bl	printf
	ldr	r2, [sp, #20]
	mov	r0, r4
	mov	r1, #0
	mov	r3, #20
	bl	pthread_create
	ldr	r0, [sp, #16]
	mov	r1, r10
	bl	pthread_join
	ldr	r1, [sp, #8]
	movw	r0, :lower16:.L.str.4
	movt	r0, :upper16:.L.str.4
	bl	printf
	mov	r0, #0
	add	sp, sp, #24
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function waits
	.type	waits,%function
	.code	32                              @ @waits
waits:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	movw	r6, :lower16:code
	movt	r6, :upper16:code
	ldr	r0, [r6]
	add	r1, r0, #256
	movw	r0, :lower16:flag
	movt	r0, :upper16:flag
	blx	r1
	movw	r5, :lower16:two
	mov	r4, r0
	movw	r0, :lower16:two_end
	ldr	r6, [r6]
	movt	r5, :upper16:two
	movt	r0, :upper16:two_end
	sub	r7, r0, r5
	mov	r1, r5
	mov	r0, r6
	mov	r2, r7
	bl	memcpy
	add	r1, r6, r7
	mov	r0, r6
	bl	__clear_cache
	movw	r0, :lower16:fixed
	mov	r1, r5
	movt	r0, :upper16:fixed
	bic	r6, r0, #1
	mov	r2, r7
	mov	r0, r6
	bl	memcpy
	add	r1, r6, r7
	mov	r0, r6
	bl	__clear_cache
	mov	r0, r4
	pop	{r4, r5, r6, r7, r11, pc}
.Lfunc_end2:
	.size	waits, .Lfunc_end2-waits
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function counts
	.type	counts,%function
	.code	32                              @ @counts
counts:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	movw	r0, :lower16:code
	movw	r1, #40000
	movt	r0, :upper16:code
	ldr	r0, [r0]
	add	r2, r0, #512
	movw	r0, :lower16:total
	movt	r0, :upper16:total
	blx	r2
	mov	r0, #0
	pop	{r11, pc}
.Lfunc_end3:
	.size	counts, .Lfunc_end3-counts
	.cantunwind
	.fnend
                                        @ -- End function
	.type	code,%object                    @ @code
	.local	code
	.comm	code,4,4
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"create %d\n"
	.size	.L.str, 11

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"%d %d\n"
	.size	.L.str.1, 7

	.type	flag,%object                    @ @flag
	.local	flag
	.comm	flag,4,4
	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"saw %d, then %d %d\n"
	.size	.L.str.2, 20

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"total %d\n"
	.size	.L.str.3, 10

	.type	total,%object                   @ @total
	.local	total
	.comm	total,4,4
	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"%d\n"
	.size	.L.str.4, 4

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals
