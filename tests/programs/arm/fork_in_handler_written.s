	.arch armv7-a
	.fpu vfpv3-d16
	.eabi_attribute 28, 1
	.eabi_attribute 20, 1
	.eabi_attribute 21, 1
	.eabi_attribute 23, 3
	.eabi_attribute 24, 1
	.eabi_attribute 25, 1
	.eabi_attribute 26, 2
	.eabi_attribute 30, 1
	.eabi_attribute 34, 1
	.eabi_attribute 18, 4
	.text
	.align	2
	.syntax unified
	.arm
	.type	splits, %function
splits:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r2, .L5
.LPIC1:
	add	r2, pc, r2
	ldr	r3, .L5+4
.LPIC0:
	add	r3, pc, r3
	mov	r1, #1
	str	r1, [r3]
	ldr	r3, .L5+8
	ldr	r3, [r2, r3]
	ldr	r0, [r3]
	bl	fflush(PLT)
	bl	fork(PLT)
	cmp	r0, #0
	bne	.L2
	ldr	r3, .L5+12
.LPIC2:
	add	r3, pc, r3
	mov	r2, #1
	str	r2, [r3, #4]
	pop	{r4, pc}
.L2:
	mov	r2, #0
	ldr	r1, .L5+16
.LPIC3:
	add	r1, pc, r1
	add	r1, r1, #8
	bl	waitpid(PLT)
	pop	{r4, pc}
.L6:
	.align	2
.L5:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC1+8)
	.word	.LANCHOR0-(.LPIC0+8)
	.word	stdout(GOT)
	.word	.LANCHOR0-(.LPIC2+8)
	.word	.LANCHOR0-(.LPIC3+8)
	.size	splits, .-splits
	.global	__clear_cache
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC1:
	.ascii	"jit %d, copy %d status %d\012\000"
	.text
	.align	2
	.global	main
	.syntax unified
	.arm
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 192
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #212
	ldr	r6, .L15
.LPIC11:
	add	r6, pc, r6
	ldr	r2, .L15+4
.LPIC13:
	add	r2, pc, r2
	ldr	r3, .L15+8
	ldr	r3, [r2, r3]
	ldr	r3, [r3]
	str	r3, [sp, #204]
	mov	r3, #0
	mov	r2, #136
	mov	r1, #0
	add	r0, sp, #68
	bl	memset(PLT)
	ldr	r3, .L15+12
.LPIC4:
	add	r3, pc, r3
	str	r3, [sp, #64]
	mov	r2, #0
	add	r1, sp, #64
	mov	r0, #10
	bl	sigaction(PLT)
	add	ip, sp, #36
	ldr	lr, .L15+16
.LPIC5:
	add	lr, pc, lr
	ldmia	lr!, {r0, r1, r2, r3}
	stmia	ip!, {r0, r1, r2, r3}
	ldm	lr, {r0, r1, r2}
	stm	ip, {r0, r1, r2}
	mov	r2, #0
	mov	r3, #0
	strd	r2, [sp, #8]
	mvn	r3, #0
	str	r3, [sp]
	mov	r3, #34
	mov	r2, #7
	mov	r1, #4096
	mov	r0, #0
	bl	mmap64(PLT)
	mov	r4, r0
	add	ip, sp, #36
	ldmia	ip!, {r0, r1, r2, r3}
	str	r0, [r4]	@ unaligned
	str	r1, [r4, #4]	@ unaligned
	str	r2, [r4, #8]	@ unaligned
	str	r3, [r4, #12]	@ unaligned
	ldmia	ip!, {r0, r1, r2}
	str	r0, [r4, #16]	@ unaligned
	str	r1, [r4, #20]	@ unaligned
	str	r2, [r4, #24]	@ unaligned
	add	r1, r4, #4096
	mov	r0, r4
	bl	__clear_cache(PLT)
	bl	fork(PLT)
	subs	r5, r0, #0
	beq	.L12
	ldr	r7, .L15+20
.LPIC6:
	add	r7, pc, r7
	mov	r0, r7
	blx	r4
	ldr	r3, [r7, #4]
	ldr	r2, [r7, #8]
	str	r2, [sp]
	cmp	r0, #10
	movls	r2, #0
	movhi	r2, #1
	ldr	r1, .L15+24
.LPIC9:
	add	r1, pc, r1
	mov	r0, #2
	bl	__printf_chk(PLT)
	ldr	r3, [r7, #4]
	cmp	r3, #0
	bne	.L13
	mov	r3, #0
	mov	r2, r3
	add	r1, sp, #16
	mov	r0, r5
	bl	wait4(PLT)
	ldr	r2, .L15+28
.LPIC12:
	add	r2, pc, r2
	ldr	r3, .L15+8
	ldr	r3, [r2, r3]
	ldr	r2, [r3]
	ldr	r3, [sp, #204]
	eors	r2, r3, r2
	mov	r3, #0
	bne	.L14
	mov	r0, #0
	add	sp, sp, #212
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L12:
	mov	r4, #0
	str	r4, [sp, #16]
	add	r5, sp, #16
	str	r4, [r5, #4]
	str	r4, [r5, #12]
	mov	r3, #23040
	movt	r3, 610
	str	r3, [sp, #24]
	mov	r1, r4
	mov	r0, r5
	bl	__nanosleep64(PLT)
	bl	getppid(PLT)
	mov	r1, #10
	bl	kill(PLT)
	str	r4, [sp, #16]
	str	r4, [r5, #4]
	str	r4, [r5, #12]
	movw	r3, #38528
	movt	r3, 152
	str	r3, [sp, #24]
	mov	r1, r4
	mov	r0, r5
	bl	__nanosleep64(PLT)
	mov	r0, r4
	bl	_exit(PLT)
.L13:
	ldr	r3, .L15+32
	ldr	r3, [r6, r3]
	ldr	r0, [r3]
	bl	fflush(PLT)
	mov	r0, #3
	bl	_exit(PLT)
.L14:
	bl	__stack_chk_fail(PLT)
.L16:
	.align	2
.L15:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC11+8)
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC13+8)
	.word	__stack_chk_guard(GOT)
	.word	splits-(.LPIC4+8)
	.word	.LANCHOR1-(.LPIC5+8)
	.word	.LANCHOR0-(.LPIC6+8)
	.word	.LC1-(.LPIC9+8)
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC12+8)
	.word	stdout(GOT)
	.size	main, .-main
	.section	.rodata
	.align	2
	.set	.LANCHOR1,. + 0
.LC0:
	.word	-476049408
	.word	-494858239
	.word	-443539456
	.word	-481165312
	.word	184549371
	.word	-509607935
	.word	-516948194
	.bss
	.align	2
	.set	.LANCHOR0,. + 0
	.type	count, %object
	.size	count, 4
count:
	.space	4
	.type	copy, %object
	.size	copy, 4
copy:
	.space	4
	.type	status, %object
	.size	status, 4
status:
	.space	4
