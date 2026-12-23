	.text
	.file	"heap.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
// %bb.0:
	sub	sp, sp, #208
	stp	x29, x30, [sp, #192]            // 16-byte Folded Spill
	add	x29, sp, #192
	mov	x8, #34464                      // =0x86a0
	movk	x8, #1, lsl #16
	str	x8, [sp, #72]                   // 8-byte Folded Spill
	mov	x0, xzr
	stur	x0, [x29, #-88]                 // 8-byte Folded Spill
	mov	x1, #12288                      // =0x3000
	str	x1, [sp, #80]                   // 8-byte Folded Spill
	mov	x2, #34                         // =0x22
	str	x2, [sp, #96]                   // 8-byte Folded Spill
	bl	map
	stur	x0, [x29, #-8]
	ldur	x8, [x29, #-8]
	mov	x10, #4096                      // =0x1000
	stur	x10, [x29, #-48]                // 8-byte Folded Spill
	udiv	x9, x8, x10
	mul	x9, x9, x10
	subs	x0, x8, x9
	bl	print_num
	ldr	x1, [sp, #80]                   // 8-byte Folded Reload
	ldur	x0, [x29, #-8]
	bl	sum
	mov	w8, w0
	mov	w0, w8
	bl	print_num
	ldr	x1, [sp, #80]                   // 8-byte Folded Reload
	ldur	x0, [x29, #-8]
	mov	w2, #1                          // =0x1
	bl	fill
	ldur	x8, [x29, #-8]
	add	x1, x8, #1, lsl #12             // =4096
	mov	x0, #215                        // =0xd7
	stur	x0, [x29, #-80]                 // 8-byte Folded Spill
	mov	x2, #1                          // =0x1
	stur	x2, [x29, #-64]                 // 8-byte Folded Spill
	mov	x3, xzr
	stur	x3, [x29, #-72]                 // 8-byte Folded Spill
	bl	sys3
	bl	print_num
	ldur	x1, [x29, #-48]                 // 8-byte Folded Reload
	ldur	x8, [x29, #-8]
	add	x0, x8, #1, lsl #12             // =4096
	mov	x2, #50                         // =0x32
	str	x2, [sp, #88]                   // 8-byte Folded Spill
	bl	map
	ldur	x8, [x29, #-8]
	subs	x0, x0, x8
	bl	print_num
	ldr	x1, [sp, #80]                   // 8-byte Folded Reload
	ldur	x0, [x29, #-8]
	bl	sum
	mov	w8, w0
	mov	w0, w8
	bl	print_num
	ldur	x1, [x29, #-48]                 // 8-byte Folded Reload
	ldur	x8, [x29, #-8]
	add	x0, x8, #1, lsl #12             // =4096
	mov	x2, #34                         // =0x22
	movk	x2, #16, lsl #16
	bl	map
	ldur	x8, [x29, #-72]                 // 8-byte Folded Reload
	subs	x0, x8, x0
	bl	print_num
	ldr	x2, [sp, #88]                   // 8-byte Folded Reload
	ldur	x1, [x29, #-48]                 // 8-byte Folded Reload
	ldur	x8, [x29, #-8]
	add	x0, x8, #1
	bl	map
	ldur	x8, [x29, #-72]                 // 8-byte Folded Reload
	subs	x0, x8, x0
	bl	print_num
	ldr	x2, [sp, #96]                   // 8-byte Folded Reload
	ldur	x0, [x29, #-88]                 // 8-byte Folded Reload
	ldur	x1, [x29, #-72]                 // 8-byte Folded Reload
	bl	map
	ldur	x8, [x29, #-72]                 // 8-byte Folded Reload
	subs	x0, x8, x0
	bl	print_num
	ldur	x0, [x29, #-88]                 // 8-byte Folded Reload
	ldur	x1, [x29, #-48]                 // 8-byte Folded Reload
	mov	x2, #32                         // =0x20
	bl	map
	ldur	x8, [x29, #-72]                 // 8-byte Folded Reload
	subs	x0, x8, x0
	bl	print_num
	ldur	x0, [x29, #-88]                 // 8-byte Folded Reload
	ldur	x1, [x29, #-48]                 // 8-byte Folded Reload
	mov	x2, #2                          // =0x2
	bl	map
	ldur	x8, [x29, #-72]                 // 8-byte Folded Reload
	subs	x0, x8, x0
	bl	print_num
	ldur	x0, [x29, #-80]                 // 8-byte Folded Reload
	ldur	x3, [x29, #-72]                 // 8-byte Folded Reload
	ldur	x2, [x29, #-48]                 // 8-byte Folded Reload
	ldur	x8, [x29, #-8]
	add	x1, x8, #1
	bl	sys3
	ldur	x8, [x29, #-72]                 // 8-byte Folded Reload
	subs	x0, x8, x0
	bl	print_num
	ldur	x0, [x29, #-80]                 // 8-byte Folded Reload
	ldur	x3, [x29, #-72]                 // 8-byte Folded Reload
	ldur	x1, [x29, #-8]
	mov	x2, x3
	bl	sys3
	ldur	x8, [x29, #-72]                 // 8-byte Folded Reload
	subs	x0, x8, x0
	bl	print_num
	ldur	x3, [x29, #-64]                 // 8-byte Folded Reload
	ldur	x2, [x29, #-48]                 // 8-byte Folded Reload
	ldur	x1, [x29, #-8]
	mov	x0, #226                        // =0xe2
	stur	x0, [x29, #-56]                 // 8-byte Folded Spill
	bl	sys3
	bl	print_num
	ldur	x0, [x29, #-56]                 // 8-byte Folded Reload
	ldur	x2, [x29, #-48]                 // 8-byte Folded Reload
	ldur	x1, [x29, #-8]
	mov	x3, #3                          // =0x3
	bl	sys3
	bl	print_num
	bl	heap
	stur	wzr, [x29, #-12]
	stur	wzr, [x29, #-16]
	b	.LBB0_1
.LBB0_1:                                // =>This Inner Loop Header: Depth=1
	ldur	w8, [x29, #-16]
	subs	w8, w8, #40
	b.ge	.LBB0_4
	b	.LBB0_2
.LBB0_2:                                //   in Loop: Header=BB0_1 Depth=1
	ldr	x1, [sp, #72]                   // 8-byte Folded Reload
	mov	x0, xzr
	mov	x2, #33                         // =0x21
	bl	map
	stur	x0, [x29, #-24]
	ldur	x0, [x29, #-24]
	mov	x1, #100                        // =0x64
	str	x1, [sp, #40]                   // 8-byte Folded Spill
	bl	sum
	str	w0, [sp, #52]                   // 4-byte Folded Spill
	ldur	x8, [x29, #-24]
	mov	x9, #33464                      // =0x82b8
	movk	x9, #1, lsl #16
	str	x9, [sp, #56]                   // 8-byte Folded Spill
	add	x0, x8, x9
	mov	x1, #1000                       // =0x3e8
	str	x1, [sp, #64]                   // 8-byte Folded Spill
	bl	sum
	ldr	x1, [sp, #40]                   // 8-byte Folded Reload
	mov	w8, w0
	ldr	w0, [sp, #52]                   // 4-byte Folded Reload
	add	w9, w0, w8
	ldur	w8, [x29, #-12]
	add	w8, w8, w9
	stur	w8, [x29, #-12]
	ldur	x0, [x29, #-24]
	ldur	w2, [x29, #-16]
	bl	fill
	ldr	x9, [sp, #56]                   // 8-byte Folded Reload
	ldr	x1, [sp, #64]                   // 8-byte Folded Reload
	ldur	x8, [x29, #-24]
	add	x0, x8, x9
	ldur	w2, [x29, #-16]
	bl	fill
	ldr	x1, [sp, #72]                   // 8-byte Folded Reload
	ldur	x0, [x29, #-24]
	bl	sum
	ldr	x2, [sp, #72]                   // 8-byte Folded Reload
	ldur	w8, [x29, #-12]
	add	w8, w8, w0
	stur	w8, [x29, #-12]
	ldur	x1, [x29, #-24]
	mov	x0, #215                        // =0xd7
	mov	x3, xzr
	bl	sys3
	bl	print_num
	b	.LBB0_3
.LBB0_3:                                //   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-16]
	add	w8, w8, #1
	stur	w8, [x29, #-16]
	b	.LBB0_1
.LBB0_4:
	ldur	w8, [x29, #-12]
	mov	w0, w8
	bl	print_num
	mov	x0, xzr
	mov	x1, #8192                       // =0x2000
	str	x1, [sp]                        // 8-byte Folded Spill
	mov	x2, #34                         // =0x22
	bl	map
	ldr	x1, [sp]                        // 8-byte Folded Reload
	stur	x0, [x29, #-32]
	ldur	x0, [x29, #-32]
	mov	w2, #9                          // =0x9
	bl	fill
	ldr	x1, [sp]                        // 8-byte Folded Reload
	ldur	x0, [x29, #-32]
	bl	sum
	ldr	x2, [sp]                        // 8-byte Folded Reload
	stur	w0, [x29, #-36]
	ldur	x1, [x29, #-32]
	mov	x0, #216                        // =0xd8
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	mov	x3, #16384                      // =0x4000
	movk	x3, #1, lsl #16
	str	x3, [sp, #16]                   // 8-byte Folded Spill
	mov	x4, #1                          // =0x1
	mov	x6, xzr
	str	x6, [sp, #24]                   // 8-byte Folded Spill
	mov	x5, x6
	bl	sys6
	ldr	x1, [sp]                        // 8-byte Folded Reload
	stur	x0, [x29, #-32]
	ldur	x0, [x29, #-32]
	bl	sum
	ldur	w8, [x29, #-36]
	subs	w8, w0, w8
	cset	w9, eq
                                        // implicit-def: $x8
	mov	w8, w9
	and	x0, x8, #0x1
	bl	print_num
	ldur	x8, [x29, #-32]
	add	x0, x8, #2, lsl #12             // =8192
	mov	x1, #8192                       // =0x2000
	movk	x1, #1, lsl #16
	bl	sum
	mov	w8, w0
	mov	w0, w8
	bl	print_num
	ldr	x0, [sp, #8]                    // 8-byte Folded Reload
	ldr	x2, [sp, #16]                   // 8-byte Folded Reload
	ldr	x6, [sp, #24]                   // 8-byte Folded Reload
	ldur	x1, [x29, #-32]
	mov	x3, #4096                       // =0x1000
	str	x3, [sp, #32]                   // 8-byte Folded Spill
	mov	x4, x6
	mov	x5, x6
	bl	sys6
	ldur	x8, [x29, #-32]
	subs	x0, x0, x8
	bl	print_num
	ldr	x1, [sp, #32]                   // 8-byte Folded Reload
	ldur	x0, [x29, #-32]
	bl	sum
	mov	w8, w0
	mov	w0, w8
	bl	print_num
	ldur	x0, [x29, #-8]
	mov	x1, #12288                      // =0x3000
	bl	sum
	mov	w8, w0
	mov	w0, w8
	bl	print_num
	mov	w0, wzr
	ldp	x29, x30, [sp, #192]            // 16-byte Folded Reload
	add	sp, sp, #208
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        // -- End function
	.p2align	2                               // -- Begin function map
	.type	map,@function
map:                                    // @map
// %bb.0:
	sub	sp, sp, #48
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	add	x29, sp, #32
	stur	x0, [x29, #-8]
	str	x1, [sp, #16]
	str	x2, [sp, #8]
	ldur	x1, [x29, #-8]
	ldr	x2, [sp, #16]
	ldr	x4, [sp, #8]
	mov	x0, #222                        // =0xde
	mov	x3, #3                          // =0x3
	mov	x5, #-1                         // =0xffffffffffffffff
	mov	x6, xzr
	bl	sys6
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	ret
.Lfunc_end1:
	.size	map, .Lfunc_end1-map
                                        // -- End function
	.p2align	2                               // -- Begin function print_num
	.type	print_num,@function
print_num:                              // @print_num
// %bb.0:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]             // 16-byte Folded Spill
	add	x29, sp, #48
	stur	x0, [x29, #-8]
	mov	w8, #23                         // =0x17
	str	w8, [sp, #12]
	ldrsw	x9, [sp, #12]
	add	x8, sp, #16
	add	x9, x8, x9
	mov	w8, #10                         // =0xa
	strb	w8, [x9]
	b	.LBB2_1
.LBB2_1:                                // =>This Inner Loop Header: Depth=1
	ldur	x8, [x29, #-8]
	mov	x9, #10                         // =0xa
	udiv	x10, x8, x9
	mul	x10, x10, x9
	subs	x8, x8, x10
	add	x8, x8, #48
	ldr	w10, [sp, #12]
	subs	w11, w10, #1
	str	w11, [sp, #12]
	add	x10, sp, #16
                                        // kill: def $w8 killed $w8 killed $x8
	strb	w8, [x10, w11, sxtw]
	ldur	x8, [x29, #-8]
	udiv	x8, x8, x9
	stur	x8, [x29, #-8]
	b	.LBB2_2
.LBB2_2:                                //   in Loop: Header=BB2_1 Depth=1
	ldur	x8, [x29, #-8]
	cbnz	x8, .LBB2_1
	b	.LBB2_3
.LBB2_3:
	ldrsw	x9, [sp, #12]
	add	x8, sp, #16
	add	x0, x8, x9
	ldr	w9, [sp, #12]
	mov	w8, #24                         // =0x18
	subs	w9, w8, w9
                                        // implicit-def: $x8
	mov	w8, w9
	sxtw	x1, w8
	bl	print
	ldp	x29, x30, [sp, #48]             // 16-byte Folded Reload
	add	sp, sp, #64
	ret
.Lfunc_end2:
	.size	print_num, .Lfunc_end2-print_num
                                        // -- End function
	.p2align	2                               // -- Begin function sum
	.type	sum,@function
sum:                                    // @sum
// %bb.0:
	sub	sp, sp, #32
	str	x0, [sp, #24]
	str	x1, [sp, #16]
	str	wzr, [sp, #12]
	str	xzr, [sp]
	b	.LBB3_1
.LBB3_1:                                // =>This Inner Loop Header: Depth=1
	ldr	x8, [sp]
	ldr	x9, [sp, #16]
	subs	x8, x8, x9
	b.ge	.LBB3_4
	b	.LBB3_2
.LBB3_2:                                //   in Loop: Header=BB3_1 Depth=1
	ldr	w8, [sp, #12]
	mov	w9, #31                         // =0x1f
	mul	w8, w8, w9
	ldr	x9, [sp, #24]
	ldr	x10, [sp]
	ldrb	w9, [x9, x10]
	add	w8, w8, w9
	str	w8, [sp, #12]
	b	.LBB3_3
.LBB3_3:                                //   in Loop: Header=BB3_1 Depth=1
	ldr	x8, [sp]
	add	x8, x8, #1
	str	x8, [sp]
	b	.LBB3_1
.LBB3_4:
	ldr	w0, [sp, #12]
	add	sp, sp, #32
	ret
.Lfunc_end3:
	.size	sum, .Lfunc_end3-sum
                                        // -- End function
	.p2align	2                               // -- Begin function fill
	.type	fill,@function
fill:                                   // @fill
// %bb.0:
	sub	sp, sp, #32
	str	x0, [sp, #24]
	str	x1, [sp, #16]
	str	w2, [sp, #12]
	str	xzr, [sp]
	b	.LBB4_1
.LBB4_1:                                // =>This Inner Loop Header: Depth=1
	ldr	x8, [sp]
	ldr	x9, [sp, #16]
	subs	x8, x8, x9
	b.ge	.LBB4_4
	b	.LBB4_2
.LBB4_2:                                //   in Loop: Header=BB4_1 Depth=1
	ldrsw	x8, [sp, #12]
	ldr	x9, [sp]
	mov	x10, #7                         // =0x7
	mul	x9, x9, x10
	add	x8, x8, x9
	ldr	x9, [sp, #24]
	ldr	x10, [sp]
                                        // kill: def $w8 killed $w8 killed $x8
	strb	w8, [x9, x10]
	b	.LBB4_3
.LBB4_3:                                //   in Loop: Header=BB4_1 Depth=1
	ldr	x8, [sp]
	add	x8, x8, #1
	str	x8, [sp]
	b	.LBB4_1
.LBB4_4:
	add	sp, sp, #32
	ret
.Lfunc_end4:
	.size	fill, .Lfunc_end4-fill
                                        // -- End function
	.p2align	2                               // -- Begin function sys3
	.type	sys3,@function
sys3:                                   // @sys3
// %bb.0:
	sub	sp, sp, #64
	str	x0, [sp, #56]
	str	x1, [sp, #48]
	str	x2, [sp, #40]
	str	x3, [sp, #32]
	ldr	x8, [sp, #56]
	str	x8, [sp, #24]
	ldr	x8, [sp, #48]
	str	x8, [sp, #16]
	ldr	x8, [sp, #40]
	str	x8, [sp, #8]
	ldr	x8, [sp, #32]
	str	x8, [sp]
	ldr	x0, [sp, #16]
	ldr	x8, [sp, #24]
	ldr	x1, [sp, #8]
	ldr	x2, [sp]
	//APP
	svc	#0
	//NO_APP
	str	x0, [sp, #16]
	ldr	x0, [sp, #16]
	add	sp, sp, #64
	ret
.Lfunc_end5:
	.size	sys3, .Lfunc_end5-sys3
                                        // -- End function
	.p2align	2                               // -- Begin function heap
	.type	heap,@function
heap:                                   // @heap
// %bb.0:
	sub	sp, sp, #144
	stp	x29, x30, [sp, #128]            // 16-byte Folded Spill
	add	x29, sp, #128
	mov	x0, xzr
	bl	brk
	stur	x0, [x29, #-8]
	ldur	x8, [x29, #-8]
	mov	x10, #4096                      // =0x1000
	str	x10, [sp, #24]                  // 8-byte Folded Spill
	udiv	x9, x8, x10
	mul	x9, x9, x10
	subs	x0, x8, x9
	bl	print_num
	ldur	x8, [x29, #-8]
	mov	x9, #10000                      // =0x2710
	add	x0, x8, x9
	bl	brk
	ldur	x8, [x29, #-8]
	subs	x0, x0, x8
	bl	print_num
	ldur	x0, [x29, #-8]
	mov	x1, #10000                      // =0x2710
	str	x1, [sp, #16]                   // 8-byte Folded Spill
	bl	sum
	mov	w8, w0
	mov	w0, w8
	bl	print_num
	ldr	x1, [sp, #16]                   // 8-byte Folded Reload
	ldur	x0, [x29, #-8]
	mov	w2, #3                          // =0x3
	bl	fill
	ldr	x1, [sp, #16]                   // 8-byte Folded Reload
	ldur	x0, [x29, #-8]
	bl	sum
	mov	w8, w0
	mov	w0, w8
	bl	print_num
	ldur	x8, [x29, #-8]
	mov	x9, #5000                       // =0x1388
	add	x0, x8, x9
	bl	brk
	ldur	x8, [x29, #-8]
	subs	x0, x0, x8
	bl	print_num
	ldur	x8, [x29, #-8]
	mov	x9, #20000                      // =0x4e20
	add	x0, x8, x9
	bl	brk
	ldur	x8, [x29, #-8]
	subs	x0, x0, x8
	bl	print_num
	ldur	x0, [x29, #-8]
	mov	x1, #5000                       // =0x1388
	bl	sum
	mov	w8, w0
	mov	w0, w8
	bl	print_num
	ldur	x8, [x29, #-8]
	add	x0, x8, #2, lsl #12             // =8192
	mov	x1, #11808                      // =0x2e20
	bl	sum
	mov	w8, w0
	mov	w0, w8
	bl	print_num
	ldr	x0, [sp, #24]                   // 8-byte Folded Reload
	bl	brk
	ldur	x8, [x29, #-8]
	subs	x0, x0, x8
	bl	print_num
	ldur	x0, [x29, #-8]
	bl	brk
	ldur	x8, [x29, #-8]
	subs	x0, x0, x8
	bl	print_num
	mov	w1, wzr
	stur	wzr, [x29, #-12]
	add	x0, sp, #48
	mov	x2, #64                         // =0x40
	bl	memset
	str	wzr, [sp, #44]
	b	.LBB6_1
.LBB6_1:                                // =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #44]
	subs	w8, w8, #400
	b.ge	.LBB6_6
	b	.LBB6_2
.LBB6_2:                                //   in Loop: Header=BB6_1 Depth=1
	ldr	w8, [sp, #44]
	mov	w9, #5                          // =0x5
	mul	w8, w8, w9
	mov	w10, #8                         // =0x8
	sdiv	w9, w8, w10
	mul	w9, w9, w10
	subs	w8, w8, w9
	str	w8, [sp, #40]
	ldr	w8, [sp, #44]
	mov	w9, #37                         // =0x25
	mul	w8, w8, w9
	mov	w10, #500                       // =0x1f4
	sdiv	w9, w8, w10
	mul	w9, w9, w10
	subs	w8, w8, w9
	add	w9, w8, #40
                                        // implicit-def: $x8
	mov	w8, w9
	sxtw	x8, w8
	str	x8, [sp, #32]
	ldrsw	x9, [sp, #40]
	add	x8, sp, #48
	ldr	x8, [x8, x9, lsl #3]
	cbz	x8, .LBB6_4
	b	.LBB6_3
.LBB6_3:                                //   in Loop: Header=BB6_1 Depth=1
	ldrsw	x9, [sp, #40]
	add	x8, sp, #48
	ldr	x0, [x8, x9, lsl #3]
	bl	give
	b	.LBB6_4
.LBB6_4:                                //   in Loop: Header=BB6_1 Depth=1
	ldr	x0, [sp, #32]
	bl	take
	ldrsw	x9, [sp, #40]
	add	x8, sp, #48
	str	x8, [sp, #8]                    // 8-byte Folded Spill
	str	x0, [x8, x9, lsl #3]
	ldrsw	x9, [sp, #40]
	ldr	x0, [x8, x9, lsl #3]
	ldr	x1, [sp, #32]
	ldr	w2, [sp, #44]
	bl	fill
	ldr	x8, [sp, #8]                    // 8-byte Folded Reload
	ldrsw	x9, [sp, #40]
	ldr	x0, [x8, x9, lsl #3]
	ldr	x1, [sp, #32]
	bl	sum
	ldur	w8, [x29, #-12]
	add	w8, w8, w0
	stur	w8, [x29, #-12]
	b	.LBB6_5
.LBB6_5:                                //   in Loop: Header=BB6_1 Depth=1
	ldr	w8, [sp, #44]
	add	w8, w8, #1
	str	w8, [sp, #44]
	b	.LBB6_1
.LBB6_6:
	ldur	w8, [x29, #-12]
	mov	w0, w8
	bl	print_num
	ldp	x29, x30, [sp, #128]            // 16-byte Folded Reload
	add	sp, sp, #144
	ret
.Lfunc_end6:
	.size	heap, .Lfunc_end6-heap
                                        // -- End function
	.p2align	2                               // -- Begin function sys6
	.type	sys6,@function
sys6:                                   // @sys6
// %bb.0:
	sub	sp, sp, #112
	str	x0, [sp, #104]
	str	x1, [sp, #96]
	str	x2, [sp, #88]
	str	x3, [sp, #80]
	str	x4, [sp, #72]
	str	x5, [sp, #64]
	str	x6, [sp, #56]
	ldr	x8, [sp, #104]
	str	x8, [sp, #48]
	ldr	x8, [sp, #96]
	str	x8, [sp, #40]
	ldr	x8, [sp, #88]
	str	x8, [sp, #32]
	ldr	x8, [sp, #80]
	str	x8, [sp, #24]
	ldr	x8, [sp, #72]
	str	x8, [sp, #16]
	ldr	x8, [sp, #64]
	str	x8, [sp, #8]
	ldr	x8, [sp, #56]
	str	x8, [sp]
	ldr	x0, [sp, #40]
	ldr	x8, [sp, #48]
	ldr	x1, [sp, #32]
	ldr	x2, [sp, #24]
	ldr	x3, [sp, #16]
	ldr	x4, [sp, #8]
	ldr	x5, [sp]
	//APP
	svc	#0
	//NO_APP
	str	x0, [sp, #40]
	ldr	x0, [sp, #40]
	add	sp, sp, #112
	ret
.Lfunc_end7:
	.size	sys6, .Lfunc_end7-sys6
                                        // -- End function
	.p2align	2                               // -- Begin function print
	.type	print,@function
print:                                  // @print
// %bb.0:
	sub	sp, sp, #32
	stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
	add	x29, sp, #16
	str	x0, [sp, #8]
	str	x1, [sp]
	ldr	x2, [sp, #8]
	ldr	x3, [sp]
	mov	x0, #64                         // =0x40
	mov	x1, #1                          // =0x1
	bl	sys3
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #32
	ret
.Lfunc_end8:
	.size	print, .Lfunc_end8-print
                                        // -- End function
	.p2align	2                               // -- Begin function brk
	.type	brk,@function
brk:                                    // @brk
// %bb.0:
	sub	sp, sp, #32
	stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
	add	x29, sp, #16
	str	x0, [sp, #8]
	ldr	x1, [sp, #8]
	mov	x0, #214                        // =0xd6
	mov	x3, xzr
	mov	x2, x3
	bl	sys3
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #32
	ret
.Lfunc_end9:
	.size	brk, .Lfunc_end9-brk
                                        // -- End function
	.p2align	2                               // -- Begin function give
	.type	give,@function
give:                                   // @give
// %bb.0:
	sub	sp, sp, #16
	str	x0, [sp, #8]
	ldr	x8, [sp, #8]
	subs	x8, x8, #16
	str	x8, [sp]
	adrp	x9, unused
	ldr	x8, [x9, :lo12:unused]
	ldr	x10, [sp]
	str	x8, [x10]
	ldr	x8, [sp]
	str	x8, [x9, :lo12:unused]
	add	sp, sp, #16
	ret
.Lfunc_end10:
	.size	give, .Lfunc_end10-give
                                        // -- End function
	.p2align	2                               // -- Begin function take
	.type	take,@function
take:                                   // @take
// %bb.0:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]             // 16-byte Folded Spill
	add	x29, sp, #48
	stur	x0, [x29, #-16]
	ldur	x8, [x29, #-16]
	add	x8, x8, #15
	and	x8, x8, #0xfffffffffffffff0
	stur	x8, [x29, #-16]
	adrp	x8, unused
	add	x8, x8, :lo12:unused
	str	x8, [sp, #24]
	b	.LBB11_1
.LBB11_1:                               // =>This Inner Loop Header: Depth=1
	ldr	x8, [sp, #24]
	ldr	x8, [x8]
	cbz	x8, .LBB11_6
	b	.LBB11_2
.LBB11_2:                               //   in Loop: Header=BB11_1 Depth=1
	ldr	x8, [sp, #24]
	ldr	x8, [x8]
	ldr	x8, [x8, #8]
	ldur	x9, [x29, #-16]
	subs	x8, x8, x9
	b.lt	.LBB11_4
	b	.LBB11_3
.LBB11_3:
	ldr	x8, [sp, #24]
	ldr	x8, [x8]
	str	x8, [sp, #16]
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	ldr	x9, [sp, #24]
	str	x8, [x9]
	ldr	x8, [sp, #16]
	add	x8, x8, #16
	stur	x8, [x29, #-8]
	b	.LBB11_9
.LBB11_4:                               //   in Loop: Header=BB11_1 Depth=1
	b	.LBB11_5
.LBB11_5:                               //   in Loop: Header=BB11_1 Depth=1
	ldr	x8, [sp, #24]
	ldr	x8, [x8]
	str	x8, [sp, #24]
	b	.LBB11_1
.LBB11_6:
	mov	x0, xzr
	bl	brk
	str	x0, [sp, #8]
	ldr	x8, [sp, #8]
	add	x8, x8, #16
	ldur	x9, [x29, #-16]
	add	x0, x8, x9
	bl	brk
	ldr	x8, [sp, #8]
	add	x8, x8, #16
	ldur	x9, [x29, #-16]
	add	x8, x8, x9
	subs	x8, x0, x8
	b.eq	.LBB11_8
	b	.LBB11_7
.LBB11_7:
                                        // kill: def $x8 killed $xzr
	stur	xzr, [x29, #-8]
	b	.LBB11_9
.LBB11_8:
	ldur	x8, [x29, #-16]
	ldr	x9, [sp, #8]
	str	x8, [x9, #8]
	ldr	x8, [sp, #8]
	add	x8, x8, #16
	stur	x8, [x29, #-8]
	b	.LBB11_9
.LBB11_9:
	ldur	x0, [x29, #-8]
	ldp	x29, x30, [sp, #48]             // 16-byte Folded Reload
	add	sp, sp, #64
	ret
.Lfunc_end11:
	.size	take, .Lfunc_end11-take
                                        // -- End function
	.type	unused,@object                  // @unused
	.local	unused
	.comm	unused,8,8
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym map
	.addrsig_sym print_num
	.addrsig_sym sum
	.addrsig_sym fill
	.addrsig_sym sys3
	.addrsig_sym heap
	.addrsig_sym sys6
	.addrsig_sym print
	.addrsig_sym brk
	.addrsig_sym give
	.addrsig_sym take
	.addrsig_sym unused
