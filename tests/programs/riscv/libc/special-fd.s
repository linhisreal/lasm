	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"special.c"
	.section	.sdata,"aw",@progbits
	.p2align	3, 0x0                          # -- Begin function main
.LCPI0_0:
	.quad	0xbfe0000000000000              # double -0.5
.LCPI0_1:
	.quad	0xbff8000000000000              # double -1.5
.LCPI0_2:
	.quad	0x4010000000000000              # double 4
	.text
	.globl	main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -144
	sw	ra, 140(sp)                     # 4-byte Folded Spill
	sw	s0, 136(sp)                     # 4-byte Folded Spill
	sw	s1, 132(sp)                     # 4-byte Folded Spill
	sw	s2, 128(sp)                     # 4-byte Folded Spill
	sw	s3, 124(sp)                     # 4-byte Folded Spill
	sw	s4, 120(sp)                     # 4-byte Folded Spill
	sw	s5, 116(sp)                     # 4-byte Folded Spill
	fsd	fs0, 104(sp)                    # 8-byte Folded Spill
	fsd	fs1, 96(sp)                     # 8-byte Folded Spill
	fsd	fs2, 88(sp)                     # 8-byte Folded Spill
	fsd	fs3, 80(sp)                     # 8-byte Folded Spill
	fsd	fs4, 72(sp)                     # 8-byte Folded Spill
	fsd	fs5, 64(sp)                     # 8-byte Folded Spill
	fsd	fs6, 56(sp)                     # 8-byte Folded Spill
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	call	printf
	lui	a0, %hi(values)
	addi	s0, a0, %lo(values)
	lui	a0, %hi(.L.str.1)
	addi	s2, a0, %lo(.L.str.1)
	lui	a0, %hi(.L.str.3)
	addi	s3, a0, %lo(.L.str.3)
	addi	s5, s0, 216
	lui	a0, %hi(.L.str.4)
	addi	s4, a0, %lo(.L.str.4)
	lui	a0, %hi(.L.str.2)
	addi	s1, a0, %lo(.L.str.2)
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	fld	fs0, 0(s0)
	fmv.d	fa0, fs0
	call	erf
	feq.d	a0, fa0, fa0
	beqz	a0, .LBB0_5
# %bb.2:                                #   in Loop: Header=BB0_1 Depth=1
	fsd	fa0, 32(sp)
	lw	a2, 32(sp)
	lw	a3, 36(sp)
	mv	a0, s1
	call	printf
.LBB0_3:                                #   in Loop: Header=BB0_1 Depth=1
	fcvt.s.d	fa0, fs0
	call	erff
	feq.s	a0, fa0, fa0
	beqz	a0, .LBB0_6
# %bb.4:                                #   in Loop: Header=BB0_1 Depth=1
	fcvt.d.s	fa5, fa0
	fsd	fa5, 32(sp)
	lw	a2, 32(sp)
	lw	a3, 36(sp)
	mv	a0, s4
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_1
	j	.LBB0_7
.LBB0_5:                                #   in Loop: Header=BB0_1 Depth=1
	mv	a0, s2
	call	printf
	j	.LBB0_3
.LBB0_6:                                #   in Loop: Header=BB0_1 Depth=1
	mv	a0, s3
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_1
.LBB0_7:
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.6)
	addi	a0, a0, %lo(.L.str.6)
	call	printf
	lui	a0, %hi(values)
	addi	s0, a0, %lo(values)
	lui	a0, %hi(.L.str.1)
	addi	s2, a0, %lo(.L.str.1)
	lui	a0, %hi(.L.str.3)
	addi	s3, a0, %lo(.L.str.3)
	addi	s5, s0, 216
	lui	a0, %hi(.L.str.4)
	addi	s4, a0, %lo(.L.str.4)
	lui	a0, %hi(.L.str.2)
	addi	s1, a0, %lo(.L.str.2)
.LBB0_8:                                # =>This Inner Loop Header: Depth=1
	fld	fs0, 0(s0)
	fmv.d	fa0, fs0
	call	erfc
	feq.d	a0, fa0, fa0
	beqz	a0, .LBB0_12
# %bb.9:                                #   in Loop: Header=BB0_8 Depth=1
	fsd	fa0, 32(sp)
	lw	a2, 32(sp)
	lw	a3, 36(sp)
	mv	a0, s1
	call	printf
.LBB0_10:                               #   in Loop: Header=BB0_8 Depth=1
	fcvt.s.d	fa0, fs0
	call	erfcf
	feq.s	a0, fa0, fa0
	beqz	a0, .LBB0_13
# %bb.11:                               #   in Loop: Header=BB0_8 Depth=1
	fcvt.d.s	fa5, fa0
	fsd	fa5, 32(sp)
	lw	a2, 32(sp)
	lw	a3, 36(sp)
	mv	a0, s4
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_8
	j	.LBB0_14
.LBB0_12:                               #   in Loop: Header=BB0_8 Depth=1
	mv	a0, s2
	call	printf
	j	.LBB0_10
.LBB0_13:                               #   in Loop: Header=BB0_8 Depth=1
	mv	a0, s3
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_8
.LBB0_14:
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.7)
	addi	a0, a0, %lo(.L.str.7)
	call	printf
	lui	a0, %hi(values)
	addi	s0, a0, %lo(values)
	lui	a0, %hi(.L.str.1)
	addi	s2, a0, %lo(.L.str.1)
	lui	a0, %hi(.L.str.3)
	addi	s3, a0, %lo(.L.str.3)
	addi	s5, s0, 216
	lui	a0, %hi(.L.str.4)
	addi	s4, a0, %lo(.L.str.4)
	lui	a0, %hi(.L.str.2)
	addi	s1, a0, %lo(.L.str.2)
.LBB0_15:                               # =>This Inner Loop Header: Depth=1
	fld	fs0, 0(s0)
	fmv.d	fa0, fs0
	call	tgamma
	feq.d	a0, fa0, fa0
	beqz	a0, .LBB0_19
# %bb.16:                               #   in Loop: Header=BB0_15 Depth=1
	fsd	fa0, 32(sp)
	lw	a2, 32(sp)
	lw	a3, 36(sp)
	mv	a0, s1
	call	printf
.LBB0_17:                               #   in Loop: Header=BB0_15 Depth=1
	fcvt.s.d	fa0, fs0
	call	tgammaf
	feq.s	a0, fa0, fa0
	beqz	a0, .LBB0_20
# %bb.18:                               #   in Loop: Header=BB0_15 Depth=1
	fcvt.d.s	fa5, fa0
	fsd	fa5, 32(sp)
	lw	a2, 32(sp)
	lw	a3, 36(sp)
	mv	a0, s4
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_15
	j	.LBB0_21
.LBB0_19:                               #   in Loop: Header=BB0_15 Depth=1
	mv	a0, s2
	call	printf
	j	.LBB0_17
.LBB0_20:                               #   in Loop: Header=BB0_15 Depth=1
	mv	a0, s3
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_15
.LBB0_21:
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.8)
	addi	a0, a0, %lo(.L.str.8)
	call	printf
	lui	a0, %hi(values)
	addi	s0, a0, %lo(values)
	lui	a0, %hi(.L.str.1)
	addi	s2, a0, %lo(.L.str.1)
	lui	a0, %hi(.L.str.3)
	addi	s3, a0, %lo(.L.str.3)
	addi	s5, s0, 216
	lui	a0, %hi(.L.str.4)
	addi	s4, a0, %lo(.L.str.4)
	lui	a0, %hi(.L.str.2)
	addi	s1, a0, %lo(.L.str.2)
.LBB0_22:                               # =>This Inner Loop Header: Depth=1
	fld	fs0, 0(s0)
	fmv.d	fa0, fs0
	call	lgamma
	feq.d	a0, fa0, fa0
	beqz	a0, .LBB0_26
# %bb.23:                               #   in Loop: Header=BB0_22 Depth=1
	fsd	fa0, 32(sp)
	lw	a2, 32(sp)
	lw	a3, 36(sp)
	mv	a0, s1
	call	printf
.LBB0_24:                               #   in Loop: Header=BB0_22 Depth=1
	fcvt.s.d	fa0, fs0
	call	lgammaf
	feq.s	a0, fa0, fa0
	beqz	a0, .LBB0_27
# %bb.25:                               #   in Loop: Header=BB0_22 Depth=1
	fcvt.d.s	fa5, fa0
	fsd	fa5, 32(sp)
	lw	a2, 32(sp)
	lw	a3, 36(sp)
	mv	a0, s4
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_22
	j	.LBB0_28
.LBB0_26:                               #   in Loop: Header=BB0_22 Depth=1
	mv	a0, s2
	call	printf
	j	.LBB0_24
.LBB0_27:                               #   in Loop: Header=BB0_22 Depth=1
	mv	a0, s3
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_22
.LBB0_28:
	li	a0, 10
	call	putchar
	lui	a0, %hi(main.at)
	addi	s0, a0, %lo(main.at)
	lui	a0, %hi(.L.str.9)
	addi	s2, a0, %lo(.L.str.9)
	lui	a0, %hi(.L.str.10)
	addi	s1, a0, %lo(.L.str.10)
	addi	s3, s0, 88
.LBB0_29:                               # =>This Inner Loop Header: Depth=1
	fld	fs0, 0(s0)
	fmv.d	fa0, fs0
	call	j0
	fmv.d	fs1, fa0
	fneg.d	fa0, fs0
	call	j1
	fmv.d	fs2, fa0
	fmv.d	fa0, fs0
	call	y0
	fmv.d	fs3, fa0
	fmv.d	fa0, fs0
	call	y1
	fmv.d	fs4, fa0
	fcvt.s.d	fs5, fs0
	fmv.s	fa0, fs5
	call	j0f
	fcvt.d.s	fs6, fa0
	fmv.s	fa0, fs5
	call	y1f
	fcvt.d.s	fa5, fa0
	fsd	fa5, 16(sp)
	fsd	fs6, 8(sp)
	fsd	fs4, 0(sp)
	fsd	fs1, 32(sp)
	lw	a2, 32(sp)
	lw	a3, 36(sp)
	fsd	fs2, 32(sp)
	lw	a4, 32(sp)
	lw	a5, 36(sp)
	fsd	fs3, 32(sp)
	lw	a6, 32(sp)
	lw	a7, 36(sp)
	mv	a0, s2
	call	printf
	li	a0, 3
	fmv.d	fa0, fs0
	call	jn
	fmv.d	fs1, fa0
	li	a0, -20
	fmv.d	fa0, fs0
	call	jn
	fmv.d	fs2, fa0
	li	a0, 2
	fmv.d	fa0, fs0
	call	yn
	fmv.d	fs3, fa0
	li	a0, -15
	fmv.d	fa0, fs0
	call	yn
	fsd	fa0, 0(sp)
	fsd	fs1, 32(sp)
	lw	a2, 32(sp)
	lw	a3, 36(sp)
	fsd	fs2, 32(sp)
	lw	a4, 32(sp)
	lw	a5, 36(sp)
	fsd	fs3, 32(sp)
	lw	a6, 32(sp)
	lw	a7, 36(sp)
	mv	a0, s1
	call	printf
	addi	s0, s0, 8
	bne	s0, s3, .LBB0_29
# %bb.30:
	fcvt.d.w	fs0, zero
	fmv.d	fa0, fs0
	call	j0
	fmv.d	fs1, fa0
	fmv.d	fa0, fs0
	call	y0
	fmv.d	fs2, fa0
	li	a0, 5
	fmv.d	fa0, fs0
	call	jn
	fsd	fa0, 32(sp)
	lw	a6, 32(sp)
	lw	a7, 36(sp)
	fsd	fs1, 32(sp)
	lw	a2, 32(sp)
	lw	a3, 36(sp)
	fsd	fs2, 32(sp)
	lw	a4, 32(sp)
	lw	a5, 36(sp)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
	call	printf
	lui	a0, %hi(.LCPI0_0)
	fld	fa0, %lo(.LCPI0_0)(a0)
	addi	a0, sp, 52
	call	lgamma_r
	lui	a0, %hi(.LCPI0_1)
	fld	fa0, %lo(.LCPI0_1)(a0)
	addi	a0, sp, 48
	call	lgamma_r
	lui	a0, %hi(.LCPI0_2)
	fld	fa0, %lo(.LCPI0_2)(a0)
	addi	a0, sp, 44
	call	lgamma_r
	lw	a1, 52(sp)
	lw	a2, 48(sp)
	lw	a3, 44(sp)
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	call	printf
	li	a0, 0
	lw	ra, 140(sp)                     # 4-byte Folded Reload
	lw	s0, 136(sp)                     # 4-byte Folded Reload
	lw	s1, 132(sp)                     # 4-byte Folded Reload
	lw	s2, 128(sp)                     # 4-byte Folded Reload
	lw	s3, 124(sp)                     # 4-byte Folded Reload
	lw	s4, 120(sp)                     # 4-byte Folded Reload
	lw	s5, 116(sp)                     # 4-byte Folded Reload
	fld	fs0, 104(sp)                    # 8-byte Folded Reload
	fld	fs1, 96(sp)                     # 8-byte Folded Reload
	fld	fs2, 88(sp)                     # 8-byte Folded Reload
	fld	fs3, 80(sp)                     # 8-byte Folded Reload
	fld	fs4, 72(sp)                     # 8-byte Folded Reload
	fld	fs5, 64(sp)                     # 8-byte Folded Reload
	fld	fs6, 56(sp)                     # 8-byte Folded Reload
	addi	sp, sp, 144
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"erf"
	.size	.L.str, 4

	.type	values,@object                  # @values
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
values:
	.quad	0x0000000000000000              # double 0
	.quad	0x8000000000000000              # double -0
	.quad	0x3fd0000000000000              # double 0.25
	.quad	0xbfd999999999999a              # double -0.40000000000000002
	.quad	0x3fe0000000000000              # double 0.5
	.quad	0x3fe8000000000000              # double 0.75
	.quad	0x3ff0000000000000              # double 1
	.quad	0x3ff004189374bc6a              # double 1.0009999999999999
	.quad	0x3ff8000000000000              # double 1.5
	.quad	0x4000000000000000              # double 2
	.quad	0xc002666666666666              # double -2.2999999999999998
	.quad	0x400e000000000000              # double 3.75
	.quad	0x4014000000000000              # double 5
	.quad	0x401a000000000000              # double 6.5
	.quad	0x402899999999999a              # double 12.300000000000001
	.quad	0x403b000000000000              # double 27
	.quad	0x403e000000000000              # double 30
	.quad	0x4065500000000000              # double 170.5
	.quad	0x4065766666666666              # double 171.69999999999999
	.quad	0xc016000000000000              # double -5.5
	.quad	0xc044200000000000              # double -40.25
	.quad	0xc067300000000000              # double -185.5
	.quad	0x3bc79ca10c924223              # double 9.9999999999999995E-21
	.quad	0x4202a05f20000000              # double 1.0E+10
	.quad	0xc008000000000000              # double -3
	.quad	0x7ff0000000000000              # double +Inf
	.quad	0x7ff8000000000000              # double NaN
	.size	values, 216

	.type	.L.str.1,@object                # @.str.1
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.1:
	.asciz	" nan"
	.size	.L.str.1, 5

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	" %.14g"
	.size	.L.str.2, 7

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"/nan"
	.size	.L.str.3, 5

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"/%.5g"
	.size	.L.str.4, 6

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"erfc"
	.size	.L.str.6, 5

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"tgamma"
	.size	.L.str.7, 7

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"lgamma"
	.size	.L.str.8, 7

	.type	main.at,@object                 # @main.at
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
main.at:
	.quad	0x3fd0000000000000              # double 0.25
	.quad	0x3ff0000000000000              # double 1
	.quad	0x4000000000000000              # double 2
	.quad	0x400e000000000000              # double 3.75
	.quad	0x401a000000000000              # double 6.5
	.quad	0x4028800000000000              # double 12.25
	.quad	0x4038000000000000              # double 24
	.quad	0x4039800000000000              # double 25.5
	.quad	0x403e000000000000              # double 30
	.quad	0x4058f00000000000              # double 99.75
	.quad	0x408f440000000000              # double 1000.5
	.size	main.at, 88

	.type	.L.str.9,@object                # @.str.9
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.9:
	.asciz	"%.12g %.12g %.12g %.12g %.5g %.5g"
	.size	.L.str.9, 34

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	" %.12g %.12g %.12g %.12g\n"
	.size	.L.str.10, 26

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	"%g %g %g\n"
	.size	.L.str.11, 10

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	"%d %d %d\n"
	.size	.L.str.12, 10

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
