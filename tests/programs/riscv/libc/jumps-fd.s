	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"jumps.c"
	.globl	climb                           # -- Begin function climb
	.p2align	1
	.type	climb,@function
climb:                                  # @climb
# %bb.0:
	addi	sp, sp, -96
	sw	ra, 92(sp)                      # 4-byte Folded Spill
	sw	s0, 88(sp)                      # 4-byte Folded Spill
	sw	s1, 84(sp)                      # 4-byte Folded Spill
	sw	s2, 80(sp)                      # 4-byte Folded Spill
	sw	s3, 76(sp)                      # 4-byte Folded Spill
	mv	s0, a1
	mv	s1, a0
	lui	a0, %hi(.L.str)
	addi	s2, a0, %lo(.L.str)
	addi	a0, sp, 12
	li	a1, 64
	mv	a2, s2
	mv	a3, s1
	call	snprintf
	lbu	a0, 12(sp)
	fld	fa5, 0(s0)
	addi	a0, a0, -48
	fcvt.d.w	fa4, a0
	fadd.d	fa5, fa5, fa4
	fsd	fa5, 0(s0)
	beqz	s1, .LBB0_3
# %bb.1:
	addi	s1, s1, -1
	li	s3, -1
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	addi	a0, sp, 12
	li	a1, 64
	mv	a2, s2
	mv	a3, s1
	call	snprintf
	lbu	a0, 12(sp)
	fld	fa5, 0(s0)
	addi	a0, a0, -48
	fcvt.d.w	fa4, a0
	fadd.d	fa5, fa5, fa4
	addi	s1, s1, -1
	fsd	fa5, 0(s0)
	bne	s1, s3, .LBB0_2
.LBB0_3:
	lui	a0, %hi(outer)
	addi	a0, a0, %lo(outer)
	li	a1, 42
	call	longjmp
.Lfunc_end0:
	.size	climb, .Lfunc_end0-climb
                                        # -- End function
	.section	.sdata,"aw",@progbits
	.p2align	3, 0x0                          # -- Begin function keep
.LCPI1_0:
	.quad	0x4008000000000000              # double 3
.LCPI1_1:
	.quad	0x4010000000000000              # double 4
	.text
	.globl	keep
	.p2align	1
	.type	keep,@function
keep:                                   # @keep
# %bb.0:
	addi	sp, sp, -64
	sw	ra, 60(sp)                      # 4-byte Folded Spill
	sw	s0, 56(sp)                      # 4-byte Folded Spill
	sw	s1, 52(sp)                      # 4-byte Folded Spill
	sw	s2, 48(sp)                      # 4-byte Folded Spill
	sw	s3, 44(sp)                      # 4-byte Folded Spill
	fsd	fs0, 32(sp)                     # 8-byte Folded Spill
	fsd	fs1, 24(sp)                     # 8-byte Folded Spill
	fsd	fs2, 16(sp)                     # 8-byte Folded Spill
	fsd	fs3, 8(sp)                      # 8-byte Folded Spill
	mv	s2, a3
	mv	s1, a2
	mv	s3, a1
	mv	s0, a0
	fmv.d	fs0, fa3
	fmv.d	fs1, fa2
	fmv.d	fs3, fa1
	fmv.d	fs2, fa0
	fcvt.d.w	fa5, zero
	fsd	fa5, 0(sp)
	lui	a0, %hi(outer)
	addi	a0, a0, %lo(outer)
	call	_setjmp
	beqz	a0, .LBB1_2
# %bb.1:
	fadd.d	fa5, fs3, fs3
	lui	a1, %hi(.LCPI1_0)
	fld	fa4, %lo(.LCPI1_0)(a1)
	lui	a1, %hi(.LCPI1_1)
	fld	fa3, %lo(.LCPI1_1)(a1)
	fadd.d	fa5, fa5, fs2
	fmul.d	fa4, fs1, fa4
	fadd.d	fa5, fa5, fa4
	fmul.d	fa4, fs0, fa3
	fadd.d	fa5, fa5, fa4
	slli	a1, s0, 2
	add	a1, a1, s0
	fcvt.d.w	fa4, a1
	fadd.d	fa5, fa5, fa4
	li	a1, 6
	mul	a1, s3, a1
	fcvt.d.w	fa4, a1
	fadd.d	fa5, fa5, fa4
	slli	a1, s1, 3
	sub	a1, a1, s1
	fcvt.d.w	fa4, a1
	fadd.d	fa5, fa5, fa4
	slli	s2, s2, 3
	fcvt.d.w	fa4, s2
	fld	fa3, 0(sp)
	fadd.d	fa5, fa5, fa4
	fcvt.d.w	fa4, a0
	fadd.d	fa5, fa5, fa4
	fadd.d	fa0, fa5, fa3
	lw	ra, 60(sp)                      # 4-byte Folded Reload
	lw	s0, 56(sp)                      # 4-byte Folded Reload
	lw	s1, 52(sp)                      # 4-byte Folded Reload
	lw	s2, 48(sp)                      # 4-byte Folded Reload
	lw	s3, 44(sp)                      # 4-byte Folded Reload
	fld	fs0, 32(sp)                     # 8-byte Folded Reload
	fld	fs1, 24(sp)                     # 8-byte Folded Reload
	fld	fs2, 16(sp)                     # 8-byte Folded Reload
	fld	fs3, 8(sp)                      # 8-byte Folded Reload
	addi	sp, sp, 64
	ret
.LBB1_2:
	li	a0, 9
	mv	a1, sp
	call	climb
.Lfunc_end1:
	.size	keep, .Lfunc_end1-keep
                                        # -- End function
	.globl	fail                            # -- Begin function fail
	.p2align	1
	.type	fail,@function
fail:                                   # @fail
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	lui	a2, %hi(depth)
	lw	a3, %lo(depth)(a2)
	mv	a1, a0
	addi	a3, a3, 1
	li	a0, 2
	sw	a3, %lo(depth)(a2)
	blt	a0, a1, .LBB2_2
# %bb.1:
	lui	a0, %hi(inner)
	addi	a0, a0, %lo(inner)
	call	_longjmp
.LBB2_2:
	lui	a0, %hi(outer)
	addi	a0, a0, %lo(outer)
	call	longjmp
.Lfunc_end2:
	.size	fail, .Lfunc_end2-fail
                                        # -- End function
	.globl	leave                           # -- Begin function leave
	.p2align	1
	.type	leave,@function
leave:                                  # @leave
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	lui	a2, %hi(seen)
	lw	a3, %lo(seen)(a2)
	mv	a1, a0
	addi	a3, a3, 1
	sw	a3, %lo(seen)(a2)
	lui	a0, %hi(around)
	addi	a0, a0, %lo(around)
	call	siglongjmp
.Lfunc_end3:
	.size	leave, .Lfunc_end3-leave
                                        # -- End function
	.section	.sdata,"aw",@progbits
	.p2align	3, 0x0                          # -- Begin function main
.LCPI4_0:
	.quad	0x3ff8000000000000              # double 1.5
.LCPI4_1:
	.quad	0x4004000000000000              # double 2.5
.LCPI4_2:
	.quad	0x400c000000000000              # double 3.5
.LCPI4_3:
	.quad	0x4012000000000000              # double 4.5
	.text
	.globl	main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(.LCPI4_0)
	fld	fa0, %lo(.LCPI4_0)(a0)
	lui	a0, %hi(.LCPI4_1)
	fld	fa1, %lo(.LCPI4_1)(a0)
	lui	a0, %hi(.LCPI4_2)
	fld	fa2, %lo(.LCPI4_2)(a0)
	lui	a0, %hi(.LCPI4_3)
	fld	fa3, %lo(.LCPI4_3)(a0)
	li	s2, 5
	li	a1, 6
	li	a2, 7
	li	a3, 8
	mv	a0, s2
	call	keep
	fsd	fa0, 0(sp)
	lw	a2, 0(sp)
	lw	a3, 4(sp)
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	sw	zero, 12(sp)
	lui	a0, %hi(outer)
	addi	s0, a0, %lo(outer)
	mv	a0, s0
	call	setjmp
	mv	s1, a0
	lui	a0, %hi(.L.str.2)
	addi	a0, a0, %lo(.L.str.2)
	mv	a1, s1
	call	printf
	blt	s1, s2, .LBB4_6
# %bb.1:
	sw	zero, 8(sp)
	mv	a0, s0
	call	setjmp
	lw	a1, 8(sp)
	addi	a2, a1, 1
	sw	a2, 8(sp)
	beqz	a1, .LBB4_7
# %bb.2:
	lw	a2, 8(sp)
	lui	a1, %hi(depth)
	lw	a3, %lo(depth)(a1)
	mv	a1, a0
	lui	a0, %hi(.L.str.4)
	addi	a0, a0, %lo(.L.str.4)
	call	printf
	lui	a0, %hi(leave)
	addi	a1, a0, %lo(leave)
	li	a0, 10
	call	signal
	lui	a0, %hi(around)
	addi	s0, a0, %lo(around)
	li	a1, 1
	mv	a0, s0
	call	__sigsetjmp
	lui	s1, %hi(seen)
	lw	a2, %lo(seen)(s1)
	mv	a1, a0
	lui	a0, %hi(.L.str.5)
	addi	a0, a0, %lo(.L.str.5)
	call	printf
	lw	a0, %lo(seen)(s1)
	li	a1, 2
	blt	a1, a0, .LBB4_4
# %bb.3:
	li	a0, 10
	call	raise
.LBB4_4:
	li	a1, 0
	mv	a0, s0
	call	__sigsetjmp
	beqz	a0, .LBB4_8
# %bb.5:
	lui	a0, %hi(.L.str.6)
	addi	a0, a0, %lo(.L.str.6)
	call	puts
	li	a0, 0
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB4_6:
	lui	a0, %hi(inner)
	addi	a0, a0, %lo(inner)
	call	_setjmp
	lw	a1, 12(sp)
	addi	a1, a1, 1
	sw	a1, 12(sp)
	lw	a2, 12(sp)
	mv	a1, a0
	lui	a0, %hi(.L.str.3)
	addi	a0, a0, %lo(.L.str.3)
	call	printf
	lw	a0, 12(sp)
	call	fail
.LBB4_7:
	lui	a0, %hi(outer)
	addi	a0, a0, %lo(outer)
	call	longjmp
.LBB4_8:
	lui	a0, %hi(around)
	addi	a0, a0, %lo(around)
	li	a1, 7
	call	__longjmp_chk
.Lfunc_end4:
	.size	main, .Lfunc_end4-main
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%d"
	.size	.L.str, 3

	.type	outer,@object                   # @outer
	.bss
	.globl	outer
	.p2align	3, 0x0
outer:
	.zero	512
	.size	outer, 512

	.type	depth,@object                   # @depth
	.section	.sbss,"aw",@nobits
	.globl	depth
	.p2align	2, 0x0
depth:
	.word	0                               # 0x0
	.size	depth, 4

	.type	inner,@object                   # @inner
	.bss
	.globl	inner
	.p2align	3, 0x0
inner:
	.zero	512
	.size	inner, 512

	.type	seen,@object                    # @seen
	.section	.sbss,"aw",@nobits
	.globl	seen
	.p2align	2, 0x0
seen:
	.word	0                               # 0x0
	.size	seen, 4

	.type	around,@object                  # @around
	.bss
	.globl	around
	.p2align	3, 0x0
around:
	.zero	512
	.size	around, 512

	.type	.L.str.1,@object                # @.str.1
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.1:
	.asciz	"%g\n"
	.size	.L.str.1, 4

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"outer %d\n"
	.size	.L.str.2, 10

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"  inner %d turn %d\n"
	.size	.L.str.3, 20

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"%d %d %d\n"
	.size	.L.str.4, 10

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"signal %d seen %d\n"
	.size	.L.str.5, 19

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"done"
	.size	.L.str.6, 5

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym leave
	.addrsig_sym outer
	.addrsig_sym inner
	.addrsig_sym seen
	.addrsig_sym around
