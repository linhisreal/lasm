# exit: 4
	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"float.c"
	.section	.sdata,"aw",@progbits
	.p2align	3, 0x0                          # -- Begin function main
.LCPI0_0:
	.quad	0xc008000000000000              # double -3
.LCPI0_1:
	.quad	0x4000000000000000              # double 2
.LCPI0_2:
	.quad	0x3fe0000000000000              # double 0.5
.LCPI0_3:
	.quad	0x401c000000000000              # double 7
.LCPI0_4:
	.quad	0x4008000000000000              # double 3
.LCPI0_5:
	.quad	0x3ff0000000000000              # double 1
	.text
	.globl	main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -128
	sw	ra, 124(sp)                     # 4-byte Folded Spill
	sw	s0, 120(sp)                     # 4-byte Folded Spill
	sw	s1, 116(sp)                     # 4-byte Folded Spill
	sw	s2, 112(sp)                     # 4-byte Folded Spill
	sw	s3, 108(sp)                     # 4-byte Folded Spill
	sw	s4, 104(sp)                     # 4-byte Folded Spill
	sw	s5, 100(sp)                     # 4-byte Folded Spill
	lui	a0, %hi(dv)
	addi	a0, a0, %lo(dv)
	fcvt.d.w	fa5, zero
	addi	a1, a0, 40
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	fld	fa4, 0(a0)
	fld	fa3, 0(a0)
	addi	a0, a0, 8
	fmadd.d	fa5, fa4, fa3, fa5
	bne	a0, a1, .LBB0_1
# %bb.2:
	li	s3, 0
	li	s2, -1
	fsd	fa5, 64(sp)
	lw	s0, 64(sp)
	li	s4, 10
	sb	s4, 99(sp)
	li	s5, -23
	addi	s1, sp, 98
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s3
	li	a3, 0
	call	__udivdi3
	seqz	a2, s3
	mul	a3, a0, s4
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s5, s5, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s3, a1
	beqz	a2, .LBB0_3
# %bb.4:
	addi	a2, s5, 24
	addi	a0, sp, 76
	sub	a1, a0, s5
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(fv)
	addi	a0, a0, %lo(fv)
	fmv.w.x	fa5, zero
	lui	a1, 263168
	fmv.w.x	fa4, a1
	addi	a1, a0, 16
.LBB0_5:                                # =>This Inner Loop Header: Depth=1
	flw	fa3, 0(a0)
	fdiv.s	fa3, fa3, fa4
	addi	a0, a0, 4
	fadd.s	fa5, fa5, fa3
	bne	a0, a1, .LBB0_5
# %bb.6:
	li	s3, 0
	fmv.x.w	s0, fa5
	li	s4, 10
	sb	s4, 99(sp)
	li	s5, -23
	addi	s1, sp, 98
.LBB0_7:                                # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s3
	li	a3, 0
	call	__udivdi3
	seqz	a2, s3
	mul	a3, a0, s4
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s5, s5, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s3, a1
	beqz	a2, .LBB0_7
# %bb.8:
	addi	a2, s5, 24
	addi	a0, sp, 76
	sub	a1, a0, s5
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(dv+16)
	fld	fa5, %lo(dv+16)(a0)
	lui	a0, %hi(.LCPI0_0)
	fld	fa4, %lo(.LCPI0_0)(a0)
	lui	a0, %hi(.LCPI0_1)
	fld	fa3, %lo(.LCPI0_1)(a0)
	lui	a0, %hi(.LCPI0_2)
	fld	fa2, %lo(.LCPI0_2)(a0)
	lui	a0, %hi(.LCPI0_3)
	fld	fa1, %lo(.LCPI0_3)(a0)
	fmadd.d	fa4, fa5, fa3, fa4
	fmadd.d	fa5, fa4, fa5, fa2
	fdiv.d	fa5, fa5, fa1
	fsd	fa5, 56(sp)
	lw	a0, 56(sp)
	li	s3, 0
	and	s0, a0, s2
	li	s4, 10
	sb	s4, 99(sp)
	li	s5, -23
	addi	s1, sp, 98
.LBB0_9:                                # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s3
	li	a3, 0
	call	__udivdi3
	seqz	a2, s3
	mul	a3, a0, s4
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s5, s5, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s3, a1
	beqz	a2, .LBB0_9
# %bb.10:
	addi	a2, s5, 24
	addi	a0, sp, 76
	sub	a1, a0, s5
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(dv+24)
	fld	fa5, %lo(dv+24)(a0)
	fsqrt.d	fa5, fa5
	fsd	fa5, 48(sp)
	lw	a0, 48(sp)
	li	s3, 0
	and	s0, a0, s2
	li	s4, 10
	sb	s4, 99(sp)
	li	s5, -23
	addi	s1, sp, 98
.LBB0_11:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s3
	li	a3, 0
	call	__udivdi3
	seqz	a2, s3
	mul	a3, a0, s4
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s5, s5, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s3, a1
	beqz	a2, .LBB0_11
# %bb.12:
	addi	a2, s5, 24
	addi	a0, sp, 76
	sub	a1, a0, s5
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(fv+4)
	flw	fa5, %lo(fv+4)(a0)
	li	s3, 0
	fsqrt.s	fa5, fa5
	fmv.x.w	s0, fa5
	li	s4, 10
	sb	s4, 99(sp)
	li	s5, -23
	addi	s1, sp, 98
.LBB0_13:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s3
	li	a3, 0
	call	__udivdi3
	seqz	a2, s3
	mul	a3, a0, s4
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s5, s5, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s3, a1
	beqz	a2, .LBB0_13
# %bb.14:
	addi	a2, s5, 24
	addi	a0, sp, 76
	sub	a1, a0, s5
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(dv+8)
	fld	fa5, %lo(dv+8)(a0)
	fsd	fa5, 40(sp)
	lw	a0, 40(sp)
	li	s3, 0
	and	s0, a0, s2
	li	s4, 10
	sb	s4, 99(sp)
	li	s5, -23
	addi	s1, sp, 98
.LBB0_15:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s3
	li	a3, 0
	call	__udivdi3
	seqz	a2, s3
	mul	a3, a0, s4
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s5, s5, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s3, a1
	beqz	a2, .LBB0_15
# %bb.16:
	addi	a2, s5, 24
	addi	a0, sp, 76
	sub	a1, a0, s5
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(dv)
	fld	fa5, %lo(dv)(a0)
	addi	a0, a0, %lo(dv)
	fld	fa4, 8(a0)
	fmin.d	fa5, fa5, fa4
	fsd	fa5, 32(sp)
	lw	a0, 32(sp)
	li	s3, 0
	and	s0, a0, s2
	li	s4, 10
	sb	s4, 99(sp)
	li	s5, -23
	addi	s1, sp, 98
.LBB0_17:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s3
	li	a3, 0
	call	__udivdi3
	seqz	a2, s3
	mul	a3, a0, s4
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s5, s5, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s3, a1
	beqz	a2, .LBB0_17
# %bb.18:
	addi	a2, s5, 24
	addi	a0, sp, 76
	sub	a1, a0, s5
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(dv)
	fld	fa5, %lo(dv)(a0)
	addi	a0, a0, %lo(dv)
	fld	fa4, 8(a0)
	fmax.d	fa5, fa5, fa4
	fsd	fa5, 24(sp)
	lw	a0, 24(sp)
	li	s3, 0
	and	s0, a0, s2
	li	s4, 10
	sb	s4, 99(sp)
	li	s5, -23
	addi	s1, sp, 98
.LBB0_19:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s3
	li	a3, 0
	call	__udivdi3
	seqz	a2, s3
	mul	a3, a0, s4
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s5, s5, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s3, a1
	beqz	a2, .LBB0_19
# %bb.20:
	addi	a2, s5, 24
	addi	a0, sp, 76
	sub	a1, a0, s5
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(dv+24)
	fld	fa5, %lo(dv+24)(a0)
	lui	a0, %hi(.LCPI0_4)
	fld	fa4, %lo(.LCPI0_4)(a0)
	li	s3, 0
	fdiv.d	fa5, fa5, fa4
	fcvt.w.d	s0, fa5, rtz
	li	s4, 10
	sb	s4, 99(sp)
	li	s5, -23
	addi	s1, sp, 98
.LBB0_21:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s3
	li	a3, 0
	call	__udivdi3
	seqz	a2, s3
	mul	a3, a0, s4
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s5, s5, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s3, a1
	beqz	a2, .LBB0_21
# %bb.22:
	addi	a2, s5, 24
	addi	a0, sp, 76
	sub	a1, a0, s5
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(fv+8)
	flw	fa5, %lo(fv+8)(a0)
	li	s3, 0
	fcvt.w.s	s0, fa5, rtz
	li	s4, 10
	sb	s4, 99(sp)
	li	s5, -23
	addi	s1, sp, 98
.LBB0_23:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s3
	li	a3, 0
	call	__udivdi3
	seqz	a2, s3
	mul	a3, a0, s4
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s5, s5, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s3, a1
	beqz	a2, .LBB0_23
# %bb.24:
	addi	a2, s5, 24
	addi	a0, sp, 76
	sub	a1, a0, s5
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(fv+4)
	flw	fa5, %lo(fv+4)(a0)
	li	s3, 0
	fcvt.w.s	s0, fa5, rtz
	li	s4, 10
	sb	s4, 99(sp)
	li	s5, -23
	addi	s1, sp, 98
.LBB0_25:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s3
	li	a3, 0
	call	__udivdi3
	seqz	a2, s3
	mul	a3, a0, s4
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s5, s5, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s3, a1
	beqz	a2, .LBB0_25
# %bb.26:
	addi	a2, s5, 24
	addi	a0, sp, 76
	sub	a1, a0, s5
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a1, %hi(iv)
	lw	a0, %lo(iv)(a1)
	lw	a1, %lo(iv+4)(a1)
	call	__floatdidf
	fsd	fa0, 16(sp)
	lw	a0, 16(sp)
	li	s3, 0
	and	s0, a0, s2
	li	s4, 10
	sb	s4, 99(sp)
	li	s5, -23
	addi	s1, sp, 98
.LBB0_27:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s3
	li	a3, 0
	call	__udivdi3
	seqz	a2, s3
	mul	a3, a0, s4
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s5, s5, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s3, a1
	beqz	a2, .LBB0_27
# %bb.28:
	addi	a2, s5, 24
	addi	a0, sp, 76
	sub	a1, a0, s5
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(iv)
	addi	a1, a0, %lo(iv)
	lw	a0, 8(a1)
	lw	a1, 12(a1)
	call	__floatdisf
	li	s3, 0
	fmv.x.w	s0, fa0
	li	s4, 10
	sb	s4, 99(sp)
	li	s5, -23
	addi	s1, sp, 98
.LBB0_29:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s3
	li	a3, 0
	call	__udivdi3
	seqz	a2, s3
	mul	a3, a0, s4
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s5, s5, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s3, a1
	beqz	a2, .LBB0_29
# %bb.30:
	addi	a2, s5, 24
	addi	a0, sp, 76
	sub	a1, a0, s5
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(iv)
	addi	a1, a0, %lo(iv)
	lw	a0, 16(a1)
	lw	a1, 20(a1)
	call	__floatdidf
	fsd	fa0, 8(sp)
	lw	a0, 8(sp)
	li	s3, 0
	and	s0, a0, s2
	li	s4, 10
	sb	s4, 99(sp)
	li	s5, -23
	addi	s1, sp, 98
.LBB0_31:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s3
	li	a3, 0
	call	__udivdi3
	seqz	a2, s3
	mul	a3, a0, s4
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s5, s5, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s3, a1
	beqz	a2, .LBB0_31
# %bb.32:
	addi	a2, s5, 24
	addi	a0, sp, 76
	sub	a1, a0, s5
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(fv)
	flw	fa5, %lo(fv)(a0)
	fcvt.d.s	fa5, fa5
	fsd	fa5, 0(sp)
	lw	a0, 0(sp)
	li	s3, 0
	and	s0, a0, s2
	li	s4, 10
	sb	s4, 99(sp)
	li	s5, -23
	addi	s1, sp, 98
.LBB0_33:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s3
	li	a3, 0
	call	__udivdi3
	seqz	a2, s3
	mul	a3, a0, s4
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s5, s5, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s3, a1
	beqz	a2, .LBB0_33
# %bb.34:
	addi	a2, s5, 24
	addi	a0, sp, 76
	sub	a1, a0, s5
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(dv+16)
	fld	fa5, %lo(dv+16)(a0)
	li	s3, 0
	fcvt.s.d	fa5, fa5
	fmv.x.w	s0, fa5
	li	s4, 10
	sb	s4, 99(sp)
	li	s5, -23
	addi	s1, sp, 98
.LBB0_35:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s3
	li	a3, 0
	call	__udivdi3
	seqz	a2, s3
	mul	a3, a0, s4
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s5, s5, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s3, a1
	beqz	a2, .LBB0_35
# %bb.36:
	addi	a2, s5, 24
	addi	a0, sp, 76
	sub	a1, a0, s5
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(scaled)
	addi	a0, a0, %lo(scaled)
	fcvt.d.w	fa5, zero
	lui	a1, %hi(.LCPI0_5)
	fld	fa4, %lo(.LCPI0_5)(a1)
	lui	a1, %hi(dv)
	addi	a2, a1, %lo(dv)
	addi	a3, a0, 64
.LBB0_37:                               # =>This Inner Loop Header: Depth=1
	fld	fa3, %lo(dv)(a1)
	fld	fa2, 32(a2)
	fmadd.d	fa3, fa5, fa3, fa2
	fsd	fa3, 0(a0)
	addi	a0, a0, 8
	fadd.d	fa5, fa5, fa4
	bne	a0, a3, .LBB0_37
# %bb.38:
	lui	a0, %hi(scaled+56)
	lw	a0, %lo(scaled+56)(a0)
	li	s4, 0
	and	s0, a0, s2
	li	s3, 10
	sb	s3, 99(sp)
	li	s2, -23
	addi	s1, sp, 98
.LBB0_39:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s4
	li	a3, 0
	call	__udivdi3
	seqz	a2, s4
	mul	a3, a0, s3
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s2, s2, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s4, a1
	beqz	a2, .LBB0_39
# %bb.40:
	li	a3, 0
	addi	a2, s2, 24
	addi	a0, sp, 76
	sub	a1, a0, s2
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(.LCPI0_5)
	fld	fa5, %lo(.LCPI0_5)(a0)
	lui	a0, %hi(dv)
	addi	a0, a0, %lo(dv)
	addi	a1, a0, 48
.LBB0_41:                               # =>This Inner Loop Header: Depth=1
	fld	fa4, 0(a0)
	flt.d	a2, fa5, fa4
	addi	a0, a0, 8
	add	a3, a3, a2
	bne	a0, a1, .LBB0_41
# %bb.42:
	lui	a0, %hi(dv+40)
	fld	fa5, %lo(dv+40)(a0)
	fld	fa4, %lo(dv+40)(a0)
	fdiv.d	fa5, fa5, fa4
	feq.d	a0, fa5, fa5
	xori	a1, a0, 1
	add	a1, a1, a3
	neg	a0, a0
	andi	a0, a0, 10
	add	a0, a0, a1
	lw	ra, 124(sp)                     # 4-byte Folded Reload
	lw	s0, 120(sp)                     # 4-byte Folded Reload
	lw	s1, 116(sp)                     # 4-byte Folded Reload
	lw	s2, 112(sp)                     # 4-byte Folded Reload
	lw	s3, 108(sp)                     # 4-byte Folded Reload
	lw	s4, 104(sp)                     # 4-byte Folded Reload
	lw	s5, 100(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 128
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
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
	.addrsig_sym dv
	.addrsig_sym fv
	.addrsig_sym iv
