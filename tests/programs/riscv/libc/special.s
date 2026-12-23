	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_c2p0"
	.file	"special.c"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -64
	sw	ra, 60(sp)                      # 4-byte Folded Spill
	sw	s0, 56(sp)                      # 4-byte Folded Spill
	sw	s1, 52(sp)                      # 4-byte Folded Spill
	sw	s2, 48(sp)                      # 4-byte Folded Spill
	sw	s3, 44(sp)                      # 4-byte Folded Spill
	sw	s4, 40(sp)                      # 4-byte Folded Spill
	sw	s5, 36(sp)                      # 4-byte Folded Spill
	sw	s6, 32(sp)                      # 4-byte Folded Spill
	sw	s7, 28(sp)                      # 4-byte Folded Spill
	sw	s8, 24(sp)                      # 4-byte Folded Spill
	sw	s9, 20(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	call	printf
	lui	a0, %hi(values)
	addi	s8, a0, %lo(values)
	lui	a0, %hi(.L.str.1)
	addi	s2, a0, %lo(.L.str.1)
	lui	a0, %hi(.L.str.3)
	addi	s3, a0, %lo(.L.str.3)
	addi	s9, s8, 216
	lui	a0, %hi(.L.str.4)
	addi	s4, a0, %lo(.L.str.4)
	lui	a0, %hi(.L.str.2)
	addi	s5, a0, %lo(.L.str.2)
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	lw	s6, 4(s8)
	lw	s7, 0(s8)
	mv	a0, s7
	mv	a1, s6
	call	erf
	mv	s0, a0
	mv	s1, a1
	mv	a2, a0
	mv	a3, a1
	call	__unorddf2
	bnez	a0, .LBB0_5
# %bb.2:                                #   in Loop: Header=BB0_1 Depth=1
	mv	a0, s5
	mv	a2, s0
	mv	a3, s1
	call	printf
.LBB0_3:                                #   in Loop: Header=BB0_1 Depth=1
	mv	a0, s7
	mv	a1, s6
	call	__truncdfsf2
	call	erff
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	bnez	a0, .LBB0_6
# %bb.4:                                #   in Loop: Header=BB0_1 Depth=1
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	mv	a0, s4
	mv	a3, a1
	call	printf
	addi	s8, s8, 8
	bne	s8, s9, .LBB0_1
	j	.LBB0_7
.LBB0_5:                                #   in Loop: Header=BB0_1 Depth=1
	mv	a0, s2
	call	printf
	j	.LBB0_3
.LBB0_6:                                #   in Loop: Header=BB0_1 Depth=1
	mv	a0, s3
	call	printf
	addi	s8, s8, 8
	bne	s8, s9, .LBB0_1
.LBB0_7:
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.6)
	addi	a0, a0, %lo(.L.str.6)
	call	printf
	lui	a0, %hi(values)
	addi	s8, a0, %lo(values)
	lui	a0, %hi(.L.str.1)
	addi	s2, a0, %lo(.L.str.1)
	lui	a0, %hi(.L.str.3)
	addi	s3, a0, %lo(.L.str.3)
	addi	s9, s8, 216
	lui	a0, %hi(.L.str.4)
	addi	s4, a0, %lo(.L.str.4)
	lui	a0, %hi(.L.str.2)
	addi	s5, a0, %lo(.L.str.2)
.LBB0_8:                                # =>This Inner Loop Header: Depth=1
	lw	s6, 4(s8)
	lw	s7, 0(s8)
	mv	a0, s7
	mv	a1, s6
	call	erfc
	mv	s0, a0
	mv	s1, a1
	mv	a2, a0
	mv	a3, a1
	call	__unorddf2
	bnez	a0, .LBB0_12
# %bb.9:                                #   in Loop: Header=BB0_8 Depth=1
	mv	a0, s5
	mv	a2, s0
	mv	a3, s1
	call	printf
.LBB0_10:                               #   in Loop: Header=BB0_8 Depth=1
	mv	a0, s7
	mv	a1, s6
	call	__truncdfsf2
	call	erfcf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	bnez	a0, .LBB0_13
# %bb.11:                               #   in Loop: Header=BB0_8 Depth=1
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	mv	a0, s4
	mv	a3, a1
	call	printf
	addi	s8, s8, 8
	bne	s8, s9, .LBB0_8
	j	.LBB0_14
.LBB0_12:                               #   in Loop: Header=BB0_8 Depth=1
	mv	a0, s2
	call	printf
	j	.LBB0_10
.LBB0_13:                               #   in Loop: Header=BB0_8 Depth=1
	mv	a0, s3
	call	printf
	addi	s8, s8, 8
	bne	s8, s9, .LBB0_8
.LBB0_14:
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.7)
	addi	a0, a0, %lo(.L.str.7)
	call	printf
	lui	a0, %hi(values)
	addi	s8, a0, %lo(values)
	lui	a0, %hi(.L.str.1)
	addi	s2, a0, %lo(.L.str.1)
	lui	a0, %hi(.L.str.3)
	addi	s3, a0, %lo(.L.str.3)
	addi	s9, s8, 216
	lui	a0, %hi(.L.str.4)
	addi	s4, a0, %lo(.L.str.4)
	lui	a0, %hi(.L.str.2)
	addi	s5, a0, %lo(.L.str.2)
.LBB0_15:                               # =>This Inner Loop Header: Depth=1
	lw	s6, 4(s8)
	lw	s7, 0(s8)
	mv	a0, s7
	mv	a1, s6
	call	tgamma
	mv	s0, a0
	mv	s1, a1
	mv	a2, a0
	mv	a3, a1
	call	__unorddf2
	bnez	a0, .LBB0_19
# %bb.16:                               #   in Loop: Header=BB0_15 Depth=1
	mv	a0, s5
	mv	a2, s0
	mv	a3, s1
	call	printf
.LBB0_17:                               #   in Loop: Header=BB0_15 Depth=1
	mv	a0, s7
	mv	a1, s6
	call	__truncdfsf2
	call	tgammaf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	bnez	a0, .LBB0_20
# %bb.18:                               #   in Loop: Header=BB0_15 Depth=1
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	mv	a0, s4
	mv	a3, a1
	call	printf
	addi	s8, s8, 8
	bne	s8, s9, .LBB0_15
	j	.LBB0_21
.LBB0_19:                               #   in Loop: Header=BB0_15 Depth=1
	mv	a0, s2
	call	printf
	j	.LBB0_17
.LBB0_20:                               #   in Loop: Header=BB0_15 Depth=1
	mv	a0, s3
	call	printf
	addi	s8, s8, 8
	bne	s8, s9, .LBB0_15
.LBB0_21:
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.8)
	addi	a0, a0, %lo(.L.str.8)
	call	printf
	lui	a0, %hi(values)
	addi	s8, a0, %lo(values)
	lui	a0, %hi(.L.str.1)
	addi	s2, a0, %lo(.L.str.1)
	lui	a0, %hi(.L.str.3)
	addi	s3, a0, %lo(.L.str.3)
	addi	s9, s8, 216
	lui	a0, %hi(.L.str.4)
	addi	s4, a0, %lo(.L.str.4)
	lui	a0, %hi(.L.str.2)
	addi	s5, a0, %lo(.L.str.2)
.LBB0_22:                               # =>This Inner Loop Header: Depth=1
	lw	s6, 4(s8)
	lw	s7, 0(s8)
	mv	a0, s7
	mv	a1, s6
	call	lgamma
	mv	s0, a0
	mv	s1, a1
	mv	a2, a0
	mv	a3, a1
	call	__unorddf2
	bnez	a0, .LBB0_26
# %bb.23:                               #   in Loop: Header=BB0_22 Depth=1
	mv	a0, s5
	mv	a2, s0
	mv	a3, s1
	call	printf
.LBB0_24:                               #   in Loop: Header=BB0_22 Depth=1
	mv	a0, s7
	mv	a1, s6
	call	__truncdfsf2
	call	lgammaf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	bnez	a0, .LBB0_27
# %bb.25:                               #   in Loop: Header=BB0_22 Depth=1
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	mv	a0, s4
	mv	a3, a1
	call	printf
	addi	s8, s8, 8
	bne	s8, s9, .LBB0_22
	j	.LBB0_28
.LBB0_26:                               #   in Loop: Header=BB0_22 Depth=1
	mv	a0, s2
	call	printf
	j	.LBB0_24
.LBB0_27:                               #   in Loop: Header=BB0_22 Depth=1
	mv	a0, s3
	call	printf
	addi	s8, s8, 8
	bne	s8, s9, .LBB0_22
.LBB0_28:
	li	a0, 10
	call	putchar
	lui	a1, 785920
	addi	a2, sp, 16
	li	a0, 0
	call	lgamma_r
	lui	a1, 786304
	addi	a2, sp, 12
	li	a0, 0
	call	lgamma_r
	lui	a1, 262400
	addi	a2, sp, 8
	li	a0, 0
	call	lgamma_r
	lw	a1, 16(sp)
	lw	a2, 12(sp)
	lw	a3, 8(sp)
	lui	a0, %hi(.L.str.9)
	addi	a0, a0, %lo(.L.str.9)
	call	printf
	li	a0, 0
	lw	ra, 60(sp)                      # 4-byte Folded Reload
	lw	s0, 56(sp)                      # 4-byte Folded Reload
	lw	s1, 52(sp)                      # 4-byte Folded Reload
	lw	s2, 48(sp)                      # 4-byte Folded Reload
	lw	s3, 44(sp)                      # 4-byte Folded Reload
	lw	s4, 40(sp)                      # 4-byte Folded Reload
	lw	s5, 36(sp)                      # 4-byte Folded Reload
	lw	s6, 32(sp)                      # 4-byte Folded Reload
	lw	s7, 28(sp)                      # 4-byte Folded Reload
	lw	s8, 24(sp)                      # 4-byte Folded Reload
	lw	s9, 20(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 64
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

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"%d %d %d\n"
	.size	.L.str.9, 10

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
