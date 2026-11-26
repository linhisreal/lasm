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
	.file	"coverage.c"
	.text
	.align	1
	.global	never
	.syntax unified
	.thumb
	.thumb_func
	.type	never, %function
never:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L2
.LPIC0:
	add	r2, pc
	ldr	r3, [r2]
	ldr	r1, [r2, #4]
	adds	r3, r3, #1
	adc	r1, r1, #0
	str	r3, [r2]
	str	r1, [r2, #4]
	lsls	r0, r0, #1
	bx	lr
.L3:
	.align	2
.L2:
	.word	.LANCHOR0-(.LPIC0+4)
	.size	never, .-never
	.section	.rodata.str1.4,"aMS",%progbits,1
	.align	2
.LC0:
	.ascii	"one\000"
	.text
	.align	1
	.global	count
	.syntax unified
	.thumb
	.thumb_func
	.type	count, %function
count:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r2, .L13
.LPIC2:
	add	r2, pc
	ldr	r3, [r2, #8]
	ldr	r1, [r2, #12]
	adds	r3, r3, #1
	adc	r1, r1, #0
	str	r3, [r2, #8]
	str	r1, [r2, #12]
	cmp	r0, #3
	bgt	.L5
	mov	r6, r0
	cmp	r0, #0
	it	le
	movle	r0, #0
	ble	.L4
	movs	r5, #0
	ldr	r4, .L13+4
.LPIC11:
	add	r4, pc
.L6:
	adds	r5, r5, #1
	ldr	r3, [r4, #40]
	ldr	r2, [r4, #44]
	adds	r3, r3, #1
	adc	r2, r2, #0
	str	r3, [r4, #40]
	str	r2, [r4, #44]
	cmp	r6, r5
	beq	.L12
	cmp	r5, #1
	bne	.L6
	ldr	r7, .L13+8
.LPIC6:
	add	r7, pc
	ldr	r3, [r7, #24]
	ldr	r2, [r7, #28]
	adds	r3, r3, #1
	adc	r2, r2, #0
	str	r3, [r7, #24]
	str	r2, [r7, #28]
	ldr	r0, .L13+12
.LPIC8:
	add	r0, pc
	bl	puts(PLT)
	ldr	r3, [r7, #32]
	ldr	r2, [r7, #36]
	adds	r3, r3, #1
	adc	r2, r2, #0
	str	r3, [r7, #32]
	str	r2, [r7, #36]
	b	.L6
.L5:
	ldr	r2, .L13+16
.LPIC4:
	add	r2, pc
	ldr	r3, [r2, #16]
	ldr	r1, [r2, #20]
	adds	r3, r3, #1
	adc	r1, r1, #0
	str	r3, [r2, #16]
	str	r1, [r2, #20]
	movs	r0, #1
	b	.L4
.L12:
	movs	r0, #0
.L4:
	pop	{r3, r4, r5, r6, r7, pc}
.L14:
	.align	2
.L13:
	.word	.LANCHOR0-(.LPIC2+4)
	.word	.LANCHOR0-(.LPIC11+4)
	.word	.LANCHOR0-(.LPIC6+4)
	.word	.LC0-(.LPIC8+4)
	.word	.LANCHOR0-(.LPIC4+4)
	.size	count, .-count
	.section	.rodata.str1.4
	.align	2
.LC1:
	.ascii	"/tmp/lasm/coverage.gcda\000"
	.align	2
.LC2:
	.ascii	"%d:%d \000"
	.text
	.align	1
	.global	show
	.syntax unified
	.thumb
	.thumb_func
	.type	show, %function
show:
	@ args = 0, pretend = 0, frame = 1032
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	subw	sp, sp, #1036
	ldr	r2, .L23
.LPIC32:
	add	r2, pc
	ldr	r3, .L23+4
	ldr	r3, [r2, r3]
	ldr	r3, [r3]
	str	r3, [sp, #1028]
	mov	r3, #0
	ldr	r4, .L23+8
.LPIC13:
	add	r4, pc
	ldr	r3, [r4, #48]
	ldr	r2, [r4, #52]
	adds	r3, r3, #1
	adc	r2, r2, #0
	str	r3, [r4, #48]
	str	r2, [r4, #52]
	movs	r1, #0
	ldr	r0, .L23+12
.LPIC15:
	add	r0, pc
	bl	open(PLT)
	mov	r6, r0
	ldr	r3, [r4, #56]
	ldr	r2, [r4, #60]
	adds	r3, r3, #1
	adc	r2, r2, #0
	str	r3, [r4, #56]
	str	r2, [r4, #60]
	mov	r2, #1024
	add	r1, sp, #4
	bl	read(PLT)
	mov	r5, r0
	ldr	r3, [r4, #64]
	ldr	r2, [r4, #68]
	adds	r3, r3, #1
	adc	r2, r2, #0
	str	r3, [r4, #64]
	str	r2, [r4, #68]
	adds	r7, r0, #3
	ands	r7, r7, r0, asr #32
	it	cc
	movcc	r7, r0
	mov	r0, r6
	bl	close(PLT)
	ldr	r3, [r4, #72]
	ldr	r2, [r4, #76]
	adds	r3, r3, #1
	adc	r2, r2, #0
	str	r3, [r4, #72]
	str	r2, [r4, #76]
	cmp	r5, #15
	ble	.L16
	asrs	r7, r7, #2
	add	r6, sp, #12
	movs	r5, #3
	ldr	r8, .L23+16
.LPIC22:
	add	r8, pc
	ldr	r9, .L23+20
.LPIC24:
	add	r9, pc
	ldr	r4, .L23+24
.LPIC25:
	add	r4, pc
	b	.L18
.L17:
	adds	r5, r5, #1
	ldr	r3, [r4, #88]
	ldr	r2, [r4, #92]
	adds	r3, r3, #1
	adc	r2, r2, #0
	str	r3, [r4, #88]
	str	r2, [r4, #92]
	cmp	r7, r5
	ble	.L16
.L18:
	ldr	r2, [r6, #4]!
	lsrs	r1, r2, #28
	movw	r3, #32769
	lsrs	r3, r3, r1
	tst	r3, #1
	beq	.L17
	ldr	r3, [r8, #80]
	ldr	r1, [r8, #84]
	adds	r3, r3, #1
	adc	r1, r1, #0
	str	r3, [r8, #80]
	str	r1, [r8, #84]
	mov	r1, r5
	mov	r0, r9
	bl	printf(PLT)
	b	.L17
.L16:
	ldr	r4, .L23+28
.LPIC27:
	add	r4, pc
	ldr	r3, [r4, #96]
	ldr	r2, [r4, #100]
	adds	r3, r3, #1
	adc	r2, r2, #0
	str	r3, [r4, #96]
	str	r2, [r4, #100]
	movs	r0, #10
	bl	putchar(PLT)
	ldr	r3, [r4, #104]
	ldr	r2, [r4, #108]
	adds	r3, r3, #1
	adc	r2, r2, #0
	str	r3, [r4, #104]
	str	r2, [r4, #108]
	ldr	r2, .L23+32
.LPIC31:
	add	r2, pc
	ldr	r3, .L23+4
	ldr	r3, [r2, r3]
	ldr	r2, [r3]
	ldr	r3, [sp, #1028]
	eors	r2, r3, r2
	mov	r3, #0
	bne	.L22
	addw	sp, sp, #1036
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L22:
	bl	__stack_chk_fail(PLT)
.L24:
	.align	2
.L23:
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC32+4)
	.word	__stack_chk_guard(GOT)
	.word	.LANCHOR0-(.LPIC13+4)
	.word	.LC1-(.LPIC15+4)
	.word	.LANCHOR0-(.LPIC22+4)
	.word	.LC2-(.LPIC24+4)
	.word	.LANCHOR0-(.LPIC25+4)
	.word	.LANCHOR0-(.LPIC27+4)
	.word	_GLOBAL_OFFSET_TABLE_-(.LPIC31+4)
	.size	show, .-show
	.align	1
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r4, .L29
.LPIC33:
	add	r4, pc
	ldr	r3, [r4, #112]
	ldr	r2, [r4, #116]
	adds	r3, r3, #1
	adc	r2, r2, #0
	str	r3, [r4, #112]
	str	r2, [r4, #116]
	ldr	r0, .L29+4
.LPIC35:
	add	r0, pc
	bl	unlink(PLT)
	ldr	r3, [r4, #120]
	ldr	r2, [r4, #124]
	adds	r3, r3, #1
	adc	r2, r2, #0
	str	r3, [r4, #120]
	str	r2, [r4, #124]
	movs	r5, #0
	ldr	r4, .L29+8
.LPIC38:
	add	r4, pc
.L26:
	mov	r0, r5
	bl	count(PLT)
	ldr	r3, [r4, #128]
	ldr	r2, [r4, #132]
	adds	r3, r3, #1
	adc	r2, r2, #0
	str	r3, [r4, #128]
	str	r2, [r4, #132]
	adds	r5, r5, #1
	cmp	r5, #6
	bne	.L26
	ldr	r4, .L29+12
.LPIC40:
	add	r4, pc
	ldr	r3, [r4, #136]
	ldr	r2, [r4, #140]
	adds	r3, r3, #1
	adc	r2, r2, #0
	str	r3, [r4, #136]
	str	r2, [r4, #140]
	bl	__gcov_dump(PLT)
	ldr	r3, [r4, #144]
	ldr	r2, [r4, #148]
	adds	r3, r3, #1
	adc	r2, r2, #0
	str	r3, [r4, #144]
	str	r2, [r4, #148]
	bl	show(PLT)
	ldr	r3, [r4, #152]
	ldr	r2, [r4, #156]
	adds	r3, r3, #1
	adc	r2, r2, #0
	str	r3, [r4, #152]
	str	r2, [r4, #156]
	bl	__gcov_reset(PLT)
	ldr	r3, [r4, #160]
	ldr	r2, [r4, #164]
	adds	r3, r3, #1
	adc	r2, r2, #0
	str	r3, [r4, #160]
	str	r2, [r4, #164]
	movs	r0, #9
	bl	count(PLT)
	ldr	r3, [r4, #168]
	ldr	r2, [r4, #172]
	adds	r3, r3, #1
	adc	r2, r2, #0
	str	r3, [r4, #168]
	str	r2, [r4, #172]
	bl	__gcov_dump(PLT)
	ldr	r3, [r4, #176]
	ldr	r2, [r4, #180]
	adds	r3, r3, #1
	adc	r2, r2, #0
	str	r3, [r4, #176]
	str	r2, [r4, #180]
	bl	show(PLT)
	ldr	r3, [r4, #184]
	ldr	r2, [r4, #188]
	adds	r3, r3, #1
	adc	r2, r2, #0
	str	r3, [r4, #184]
	str	r2, [r4, #188]
	movs	r0, #0
	pop	{r3, r4, r5, pc}
.L30:
	.align	2
.L29:
	.word	.LANCHOR0-(.LPIC33+4)
	.word	.LC1-(.LPIC35+4)
	.word	.LANCHOR0-(.LPIC38+4)
	.word	.LANCHOR0-(.LPIC40+4)
	.size	main, .-main
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	_sub_I_00100_0, %function
_sub_I_00100_0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r0, .L33
.LPIC54:
	add	r0, pc
	bl	__gcov_init(PLT)
	pop	{r3, pc}
.L34:
	.align	2
.L33:
	.word	.LANCHOR1-(.LPIC54+4)
	.size	_sub_I_00100_0, .-_sub_I_00100_0
	.section	.init_array.00100,"aw"
	.align	2
	.word	_sub_I_00100_0
	.text
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	_sub_D_00100_1, %function
_sub_D_00100_1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	__gcov_exit(PLT)
	pop	{r3, pc}
	.size	_sub_D_00100_1, .-_sub_D_00100_1
	.section	.fini_array.00100,"aw"
	.align	2
	.word	_sub_D_00100_1
	.section	.rodata.str1.4
	.align	2
.LC3:
	.ascii	"/tmp/lasm/coverage.gcda\000"
	.bss
	.align	3
	.set	.LANCHOR0,. + 0
	.type	__gcov0.never, %object
	.size	__gcov0.never, 8
__gcov0.never:
	.space	8
	.type	__gcov0.count, %object
	.size	__gcov0.count, 40
__gcov0.count:
	.space	40
	.type	__gcov0.show, %object
	.size	__gcov0.show, 64
__gcov0.show:
	.space	64
	.type	__gcov0.main, %object
	.size	__gcov0.main, 80
__gcov0.main:
	.space	80
	.section	.data.rel,"aw"
	.align	2
	.set	.LANCHOR1,. + 0
	.type	.LPBX0, %object
	.size	.LPBX0, 60
.LPBX0:
	.word	1110651690
	.word	0
	.word	-1315626889
	.word	1909185125
	.word	.LC3
	.word	__gcov_merge_add
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	4
	.word	.LPBX1
	.section	.data.rel.local,"aw"
	.align	2
	.type	.LPBX1, %object
	.size	.LPBX1, 16
.LPBX1:
	.word	__gcov_.main
	.word	__gcov_.show
	.word	__gcov_.count
	.word	__gcov_.never
	.type	__gcov_.never, %object
	.size	__gcov_.never, 24
__gcov_.never:
	.word	.LPBX0
	.word	1105352530
	.word	204243291
	.word	-1540324424
	.word	1
	.word	__gcov0.never
	.type	__gcov_.count, %object
	.size	__gcov_.count, 24
__gcov_.count:
	.word	.LPBX0
	.word	903106671
	.word	-1074968409
	.word	360320565
	.word	5
	.word	__gcov0.count
	.type	__gcov_.show, %object
	.size	__gcov_.show, 24
__gcov_.show:
	.word	.LPBX0
	.word	535938890
	.word	1469194411
	.word	-516645838
	.word	8
	.word	__gcov0.show
	.type	__gcov_.main, %object
	.size	__gcov_.main, 24
__gcov_.main:
	.word	.LPBX0
	.word	108032747
	.word	57757990
	.word	756687484
	.word	10
	.word	__gcov0.main
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",%progbits
