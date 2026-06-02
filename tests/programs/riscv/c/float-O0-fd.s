# exit: 4
	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"float.c"
	.section	.sdata,"aw",@progbits
	.p2align	3, 0x0                          # -- Begin function main
.LCPI0_0:
	.quad	0x4008000000000000              # double 3
.LCPI0_1:
	.quad	0x3ff0000000000000              # double 1
	.text
	.globl	main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -96
	sw	ra, 92(sp)                      # 4-byte Folded Spill
	sw	s0, 88(sp)                      # 4-byte Folded Spill
	addi	s0, sp, 96
	li	a0, 0
	sw	a0, -12(s0)
	fcvt.d.w	fa5, zero
	fsd	fa5, -24(s0)
	sw	a0, -28(s0)
	j	.LBB0_1
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	lw	a1, -28(s0)
	li	a0, 4
	blt	a0, a1, .LBB0_4
	j	.LBB0_2
.LBB0_2:                                #   in Loop: Header=BB0_1 Depth=1
	lw	a0, -28(s0)
	slli	a1, a0, 3
	lui	a0, %hi(dv)
	addi	a0, a0, %lo(dv)
	add	a1, a1, a0
	fld	fa5, 0(a1)
	lw	a1, -28(s0)
	slli	a1, a1, 3
	add	a0, a0, a1
	fld	fa4, 0(a0)
	fld	fa3, -24(s0)
	fmadd.d	fa5, fa5, fa4, fa3
	fsd	fa5, -24(s0)
	j	.LBB0_3
.LBB0_3:                                #   in Loop: Header=BB0_1 Depth=1
	lw	a0, -28(s0)
	addi	a0, a0, 1
	sw	a0, -28(s0)
	j	.LBB0_1
.LBB0_4:
	fld	fa0, -24(s0)
	call	bits
	li	a1, 0
	sw	a1, -60(s0)                     # 4-byte Folded Spill
	call	print_num
	lw	a0, -60(s0)                     # 4-byte Folded Reload
	sw	a0, -32(s0)
	sw	a0, -36(s0)
	j	.LBB0_5
.LBB0_5:                                # =>This Inner Loop Header: Depth=1
	lw	a1, -36(s0)
	li	a0, 3
	blt	a0, a1, .LBB0_8
	j	.LBB0_6
.LBB0_6:                                #   in Loop: Header=BB0_5 Depth=1
	lw	a0, -36(s0)
	slli	a1, a0, 2
	lui	a0, %hi(fv)
	addi	a0, a0, %lo(fv)
	add	a0, a0, a1
	flw	fa5, 0(a0)
	lui	a0, 263168
	fmv.w.x	fa4, a0
	fdiv.s	fa4, fa5, fa4
	flw	fa5, -32(s0)
	fadd.s	fa5, fa5, fa4
	fsw	fa5, -32(s0)
	j	.LBB0_7
.LBB0_7:                                #   in Loop: Header=BB0_5 Depth=1
	lw	a0, -36(s0)
	addi	a0, a0, 1
	sw	a0, -36(s0)
	j	.LBB0_5
.LBB0_8:
	flw	fa0, -32(s0)
	call	fbits
	li	a1, 0
	sw	a1, -64(s0)                     # 4-byte Folded Spill
	call	print_num
	lui	a0, %hi(dv)
	sw	a0, -84(s0)                     # 4-byte Folded Spill
	addi	a0, a0, %lo(dv)
	sw	a0, -68(s0)                     # 4-byte Folded Spill
	fld	fa0, 16(a0)
	call	poly
	call	bits
	lw	a1, -64(s0)                     # 4-byte Folded Reload
	call	print_num
	lw	a0, -68(s0)                     # 4-byte Folded Reload
	fld	fa5, 24(a0)
	fsqrt.d	fa0, fa5
	call	bits
	lw	a1, -64(s0)                     # 4-byte Folded Reload
	call	print_num
	lui	a0, %hi(fv)
	sw	a0, -72(s0)                     # 4-byte Folded Spill
	addi	a0, a0, %lo(fv)
	sw	a0, -80(s0)                     # 4-byte Folded Spill
	flw	fa5, 4(a0)
	fsqrt.s	fa0, fa5
	call	fbits
	lw	a1, -64(s0)                     # 4-byte Folded Reload
	call	print_num
	lw	a0, -68(s0)                     # 4-byte Folded Reload
	fld	fa5, 8(a0)
	fabs.d	fa0, fa5
	call	bits
	lw	a1, -64(s0)                     # 4-byte Folded Reload
	call	print_num
	lw	a1, -84(s0)                     # 4-byte Folded Reload
	lw	a0, -68(s0)                     # 4-byte Folded Reload
	fld	fa5, %lo(dv)(a1)
	fld	fa4, 8(a0)
	fmin.d	fa0, fa5, fa4
	call	bits
	lw	a1, -64(s0)                     # 4-byte Folded Reload
	call	print_num
	lw	a1, -84(s0)                     # 4-byte Folded Reload
	lw	a0, -68(s0)                     # 4-byte Folded Reload
	fld	fa5, %lo(dv)(a1)
	fld	fa4, 8(a0)
	fmax.d	fa0, fa5, fa4
	call	bits
	lw	a1, -64(s0)                     # 4-byte Folded Reload
	call	print_num
	lw	a0, -68(s0)                     # 4-byte Folded Reload
	lw	a1, -64(s0)                     # 4-byte Folded Reload
	fld	fa5, 24(a0)
	lui	a0, %hi(.LCPI0_0)
	fld	fa4, %lo(.LCPI0_0)(a0)
	fdiv.d	fa5, fa5, fa4
	fcvt.w.d	a0, fa5, rtz
	call	print_num
	lw	a0, -80(s0)                     # 4-byte Folded Reload
	lw	a1, -64(s0)                     # 4-byte Folded Reload
	flw	fa5, 8(a0)
	fcvt.w.s	a0, fa5, rtz
	call	print_num
	lw	a0, -80(s0)                     # 4-byte Folded Reload
	lw	a1, -64(s0)                     # 4-byte Folded Reload
	flw	fa5, 4(a0)
	fcvt.w.s	a0, fa5, rtz
	call	print_num
	lui	a1, %hi(iv)
	addi	a0, a1, %lo(iv)
	sw	a0, -76(s0)                     # 4-byte Folded Spill
	lw	a0, %lo(iv)(a1)
	lw	a1, %lo(iv+4)(a1)
	call	__floatdidf
	call	bits
	lw	a1, -64(s0)                     # 4-byte Folded Reload
	call	print_num
	lw	a1, -76(s0)                     # 4-byte Folded Reload
	lw	a0, 8(a1)
	lw	a1, 12(a1)
	call	__floatdisf
	call	fbits
	lw	a1, -64(s0)                     # 4-byte Folded Reload
	call	print_num
	lw	a1, -76(s0)                     # 4-byte Folded Reload
	lw	a0, 16(a1)
	lw	a1, 20(a1)
	call	__floatdidf
	call	bits
	lw	a1, -64(s0)                     # 4-byte Folded Reload
	call	print_num
	lw	a0, -72(s0)                     # 4-byte Folded Reload
	flw	fa5, %lo(fv)(a0)
	fcvt.d.s	fa0, fa5
	call	bits
	lw	a1, -64(s0)                     # 4-byte Folded Reload
	call	print_num
	lw	a0, -68(s0)                     # 4-byte Folded Reload
	fld	fa5, 16(a0)
	fcvt.s.d	fa0, fa5
	call	fbits
	lw	a1, -64(s0)                     # 4-byte Folded Reload
	call	print_num
	lw	a0, -64(s0)                     # 4-byte Folded Reload
	sw	a0, -40(s0)
	j	.LBB0_9
.LBB0_9:                                # =>This Inner Loop Header: Depth=1
	lw	a1, -40(s0)
	li	a0, 7
	blt	a0, a1, .LBB0_12
	j	.LBB0_10
.LBB0_10:                               #   in Loop: Header=BB0_9 Depth=1
	lw	a0, -40(s0)
	fcvt.d.w	fa5, a0
	lui	a0, %hi(dv)
	fld	fa4, %lo(dv)(a0)
	addi	a0, a0, %lo(dv)
	fld	fa3, 32(a0)
	fmadd.d	fa5, fa5, fa4, fa3
	lw	a1, -40(s0)
	lui	a0, %hi(scaled)
	addi	a0, a0, %lo(scaled)
	slli	a1, a1, 3
	add	a0, a0, a1
	fsd	fa5, 0(a0)
	j	.LBB0_11
.LBB0_11:                               #   in Loop: Header=BB0_9 Depth=1
	lw	a0, -40(s0)
	addi	a0, a0, 1
	sw	a0, -40(s0)
	j	.LBB0_9
.LBB0_12:
	lui	a0, %hi(scaled)
	addi	a0, a0, %lo(scaled)
	fld	fa0, 56(a0)
	call	bits
	li	a1, 0
	sw	a1, -88(s0)                     # 4-byte Folded Spill
	call	print_num
	lw	a0, -88(s0)                     # 4-byte Folded Reload
	sw	a0, -44(s0)
	sw	a0, -48(s0)
	j	.LBB0_13
.LBB0_13:                               # =>This Inner Loop Header: Depth=1
	lw	a1, -48(s0)
	li	a0, 5
	blt	a0, a1, .LBB0_18
	j	.LBB0_14
.LBB0_14:                               #   in Loop: Header=BB0_13 Depth=1
	lw	a0, -48(s0)
	slli	a1, a0, 3
	lui	a0, %hi(dv)
	addi	a0, a0, %lo(dv)
	add	a0, a0, a1
	fld	fa4, 0(a0)
	lui	a0, %hi(.LCPI0_1)
	fld	fa5, %lo(.LCPI0_1)(a0)
	flt.d	a0, fa5, fa4
	beqz	a0, .LBB0_16
	j	.LBB0_15
.LBB0_15:                               #   in Loop: Header=BB0_13 Depth=1
	lw	a0, -44(s0)
	addi	a0, a0, 1
	sw	a0, -44(s0)
	j	.LBB0_16
.LBB0_16:                               #   in Loop: Header=BB0_13 Depth=1
	j	.LBB0_17
.LBB0_17:                               #   in Loop: Header=BB0_13 Depth=1
	lw	a0, -48(s0)
	addi	a0, a0, 1
	sw	a0, -48(s0)
	j	.LBB0_13
.LBB0_18:
	lui	a0, %hi(dv)
	addi	a0, a0, %lo(dv)
	fld	fa5, 40(a0)
	fld	fa4, 40(a0)
	fdiv.d	fa5, fa5, fa4
	fsd	fa5, -56(s0)
	fld	fa5, -56(s0)
	feq.d	a0, fa5, fa5
	bnez	a0, .LBB0_20
	j	.LBB0_19
.LBB0_19:
	lw	a0, -44(s0)
	addi	a0, a0, 1
	sw	a0, -44(s0)
	j	.LBB0_20
.LBB0_20:
	fld	fa4, -56(s0)
	fcvt.d.w	fa5, zero
	flt.d	a0, fa5, fa4
	bnez	a0, .LBB0_23
	j	.LBB0_21
.LBB0_21:
	fld	fa5, -56(s0)
	fcvt.d.w	fa4, zero
	flt.d	a0, fa5, fa4
	bnez	a0, .LBB0_23
	j	.LBB0_22
.LBB0_22:
	fld	fa5, -56(s0)
	fcvt.d.w	fa4, zero
	feq.d	a0, fa5, fa4
	beqz	a0, .LBB0_24
	j	.LBB0_23
.LBB0_23:
	lw	a0, -44(s0)
	addi	a0, a0, 10
	sw	a0, -44(s0)
	j	.LBB0_24
.LBB0_24:
	lw	a0, -44(s0)
	lw	ra, 92(sp)                      # 4-byte Folded Reload
	lw	s0, 88(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 96
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.p2align	1                               # -- Begin function print_num
	.type	print_num,@function
print_num:                              # @print_num
# %bb.0:
	addi	sp, sp, -48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	addi	s0, sp, 48
                                        # kill: def $x12 killed $x11
                                        # kill: def $x12 killed $x10
	sw	a1, -12(s0)
	sw	a0, -16(s0)
	li	a0, 23
	sw	a0, -44(s0)
	lw	a1, -44(s0)
	addi	a0, s0, -40
	add	a1, a1, a0
	li	a0, 10
	sb	a0, 0(a1)
	j	.LBB1_1
.LBB1_1:                                # =>This Inner Loop Header: Depth=1
	lw	a3, -16(s0)
	lw	a0, -12(s0)
	slli	a2, a0, 31
	srli	a1, a3, 1
	or	a1, a1, a2
	srli	a0, a0, 1
	add	a0, a0, a1
	sltu	a1, a0, a1
	add	a1, a1, a0
	lui	a0, 838861
	addi	a2, a0, -819
	mulhu	a4, a1, a2
	srli	a5, a4, 2
	andi	a4, a4, 124
	add	a4, a4, a5
	sub	a1, a1, a4
	slli	a1, a1, 1
	andi	a3, a3, 1
	or	a1, a1, a3
	ori	a1, a1, 48
	lw	a3, -44(s0)
	addi	a4, a3, -1
	sw	a4, -44(s0)
	addi	a3, s0, -40
	add	a3, a3, a4
	sb	a1, 0(a3)
	lw	a3, -16(s0)
	lw	a1, -12(s0)
	slli	a4, a1, 31
	srli	a3, a3, 1
	or	a4, a4, a3
	srli	a3, a1, 1
	add	a1, a4, a3
	sltu	a5, a1, a4
	add	a1, a1, a5
	mulhu	a5, a1, a2
	srli	a6, a5, 2
	andi	a5, a5, -4
	add	a5, a5, a6
	sub	a5, a1, a5
	sub	a1, a4, a5
	addi	a0, a0, -820
	mul	a6, a1, a0
	mulhu	a0, a1, a2
	add	a0, a0, a6
	sltu	a4, a4, a5
	sub	a3, a3, a4
	mul	a3, a3, a2
	add	a0, a0, a3
	mul	a1, a1, a2
	sw	a1, -16(s0)
	sw	a0, -12(s0)
	j	.LBB1_2
.LBB1_2:                                #   in Loop: Header=BB1_1 Depth=1
	lw	a1, -12(s0)
	lw	a0, -16(s0)
	or	a0, a0, a1
	bnez	a0, .LBB1_1
	j	.LBB1_3
.LBB1_3:
	lw	a2, -44(s0)
	addi	a0, s0, -40
	add	a0, a0, a2
	li	a1, 24
	sub	a1, a1, a2
	call	print
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.Lfunc_end1:
	.size	print_num, .Lfunc_end1-print_num
                                        # -- End function
	.p2align	1                               # -- Begin function bits
	.type	bits,@function
bits:                                   # @bits
# %bb.0:
	addi	sp, sp, -32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	addi	s0, sp, 32
	fsd	fa0, -16(s0)
	fld	fa5, -16(s0)
	fsd	fa5, -24(s0)
	lw	a0, -24(s0)
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end2:
	.size	bits, .Lfunc_end2-bits
                                        # -- End function
	.p2align	1                               # -- Begin function fbits
	.type	fbits,@function
fbits:                                  # @fbits
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	addi	s0, sp, 16
	fsw	fa0, -12(s0)
	flw	fa5, -12(s0)
	fsw	fa5, -16(s0)
	lw	a0, -16(s0)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end3:
	.size	fbits, .Lfunc_end3-fbits
                                        # -- End function
	.section	.sdata,"aw",@progbits
	.p2align	3, 0x0                          # -- Begin function poly
.LCPI4_0:
	.quad	0xc008000000000000              # double -3
.LCPI4_1:
	.quad	0x4000000000000000              # double 2
.LCPI4_2:
	.quad	0x3fe0000000000000              # double 0.5
.LCPI4_3:
	.quad	0x401c000000000000              # double 7
	.text
	.p2align	1
	.type	poly,@function
poly:                                   # @poly
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	addi	s0, sp, 16
	fsd	fa0, -16(s0)
	fld	fa4, -16(s0)
	lui	a0, %hi(.LCPI4_0)
	fld	fa3, %lo(.LCPI4_0)(a0)
	lui	a0, %hi(.LCPI4_1)
	fld	fa5, %lo(.LCPI4_1)(a0)
	fmadd.d	fa5, fa4, fa5, fa3
	lui	a0, %hi(.LCPI4_2)
	fld	fa3, %lo(.LCPI4_2)(a0)
	fmadd.d	fa5, fa5, fa4, fa3
	lui	a0, %hi(.LCPI4_3)
	fld	fa4, %lo(.LCPI4_3)(a0)
	fdiv.d	fa0, fa5, fa4
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end4:
	.size	poly, .Lfunc_end4-poly
                                        # -- End function
	.p2align	1                               # -- Begin function print
	.type	print,@function
print:                                  # @print
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	addi	s0, sp, 16
	sw	a0, -12(s0)
	sw	a1, -16(s0)
	lw	a2, -12(s0)
	lw	a3, -16(s0)
	li	a0, 64
	li	a1, 1
	call	sys3
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end5:
	.size	print, .Lfunc_end5-print
                                        # -- End function
	.p2align	1                               # -- Begin function sys3
	.type	sys3,@function
sys3:                                   # @sys3
# %bb.0:
	addi	sp, sp, -48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	addi	s0, sp, 48
	sw	a0, -12(s0)
	sw	a1, -16(s0)
	sw	a2, -20(s0)
	sw	a3, -24(s0)
	lw	a0, -16(s0)
	sw	a0, -28(s0)
	lw	a0, -20(s0)
	sw	a0, -32(s0)
	lw	a0, -24(s0)
	sw	a0, -36(s0)
	lw	a0, -12(s0)
	sw	a0, -40(s0)
	lw	a0, -28(s0)
	lw	a1, -32(s0)
	lw	a2, -36(s0)
	lw	a7, -40(s0)
	#APP
	ecall
	#NO_APP
	sw	a0, -28(s0)
	lw	a0, -28(s0)
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.Lfunc_end6:
	.size	sys3, .Lfunc_end6-sys3
                                        # -- End function
	.type	dv,@object                      # @dv
	.data
	.p2align	3, 0x0
dv:
	.quad	0x3ff8000000000000              # double 1.5
	.quad	0xc002000000000000              # double -2.25
	.quad	0x3fb999999999999a              # double 0.10000000000000001
	.quad	0x4202a05f20000000              # double 1.0E+10
	.quad	0x4008000000000000              # double 3
	.quad	0x0000000000000000              # double 0
	.size	dv, 48

	.type	fv,@object                      # @fv
	.p2align	2, 0x0
fv:
	.word	0x3dcccccd                      # float 0.100000001
	.word	0x40200000                      # float 2.5
	.word	0xc0f80000                      # float -7.75
	.word	0x3a83126f                      # float 0.00100000005
	.size	fv, 16

	.type	iv,@object                      # @iv
	.p2align	3, 0x0
iv:
	.quad	-7                              # 0xfffffffffffffff9
	.quad	9007199254740993                # 0x20000000000001
	.quad	123456789                       # 0x75bcd15
	.size	iv, 24

	.type	scaled,@object                  # @scaled
	.local	scaled
	.comm	scaled,64,8
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym print_num
	.addrsig_sym bits
	.addrsig_sym fbits
	.addrsig_sym poly
	.addrsig_sym print
	.addrsig_sym sys3
	.addrsig_sym dv
	.addrsig_sym fv
	.addrsig_sym iv
	.addrsig_sym scaled
