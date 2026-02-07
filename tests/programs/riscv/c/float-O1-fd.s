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
	addi	sp, sp, -112
	sw	ra, 108(sp)                     # 4-byte Folded Spill
	sw	s0, 104(sp)                     # 4-byte Folded Spill
	sw	s1, 100(sp)                     # 4-byte Folded Spill
	sw	s2, 96(sp)                      # 4-byte Folded Spill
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
	li	s1, 0
	li	s2, -1
	fsd	fa5, 64(sp)
	lw	a4, 64(sp)
	li	a0, 10
	sb	a0, 95(sp)
	li	t1, -23
	addi	a1, sp, 94
	lui	a3, 838861
	addi	a7, a3, -819
	addi	a6, a3, -820
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	srli	s0, a4, 1
	slli	a5, s1, 31
	or	a5, a5, s0
	srli	a3, s1, 1
	add	s0, a5, a3
	sltu	a2, s0, a5
	add	a2, a2, s0
	mulhu	s0, a2, a7
	srli	t0, s0, 2
	andi	s0, s0, -4
	add	t0, t0, s0
	sub	a2, a2, t0
	sub	s0, a5, a2
	mul	t0, s0, a6
	mulhu	a0, s0, a7
	add	a0, a0, t0
	sltu	a2, a5, a2
	sub	a3, a3, a2
	mul	a2, a3, a7
	seqz	a3, s1
	add	s1, a0, a2
	slli	a0, s0, 1
	sub	a0, a4, a0
	sltiu	a2, a4, 10
	mul	a4, s0, a7
	ori	a0, a0, 48
	sb	a0, 0(a1)
	and	a2, a2, a3
	addi	t1, t1, 1
	addi	a1, a1, -1
	beqz	a2, .LBB0_3
# %bb.4:
	addi	a2, t1, 24
	addi	a0, sp, 72
	sub	a1, a0, t1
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
	li	s0, 0
	fmv.x.w	a4, fa5
	li	a0, 10
	sb	a0, 95(sp)
	li	t1, -23
	addi	a1, sp, 94
	lui	a3, 838861
	addi	a7, a3, -819
	addi	a6, a3, -820
.LBB0_7:                                # =>This Inner Loop Header: Depth=1
	srli	s1, a4, 1
	slli	a5, s0, 31
	or	a5, a5, s1
	srli	a3, s0, 1
	add	s1, a5, a3
	sltu	a2, s1, a5
	add	a2, a2, s1
	mulhu	s1, a2, a7
	srli	t0, s1, 2
	andi	s1, s1, -4
	add	t0, t0, s1
	sub	a2, a2, t0
	sub	s1, a5, a2
	mul	t0, s1, a6
	mulhu	a0, s1, a7
	add	a0, a0, t0
	sltu	a2, a5, a2
	sub	a3, a3, a2
	mul	a2, a3, a7
	seqz	a3, s0
	add	s0, a0, a2
	slli	a0, s1, 1
	sub	a0, a4, a0
	sltiu	a2, a4, 10
	mul	a4, s1, a7
	ori	a0, a0, 48
	sb	a0, 0(a1)
	and	a2, a2, a3
	addi	t1, t1, 1
	addi	a1, a1, -1
	beqz	a2, .LBB0_7
# %bb.8:
	addi	a2, t1, 24
	addi	a0, sp, 72
	sub	a1, a0, t1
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
	li	s0, 0
	and	a4, a0, s2
	li	a0, 10
	sb	a0, 95(sp)
	li	t1, -23
	addi	a1, sp, 94
	lui	a3, 838861
	addi	a7, a3, -819
	addi	a6, a3, -820
.LBB0_9:                                # =>This Inner Loop Header: Depth=1
	srli	s1, a4, 1
	slli	a5, s0, 31
	or	a5, a5, s1
	srli	a3, s0, 1
	add	s1, a5, a3
	sltu	a2, s1, a5
	add	a2, a2, s1
	mulhu	s1, a2, a7
	srli	t0, s1, 2
	andi	s1, s1, -4
	add	t0, t0, s1
	sub	a2, a2, t0
	sub	s1, a5, a2
	mul	t0, s1, a6
	mulhu	a0, s1, a7
	add	a0, a0, t0
	sltu	a2, a5, a2
	sub	a3, a3, a2
	mul	a2, a3, a7
	seqz	a3, s0
	add	s0, a0, a2
	slli	a0, s1, 1
	sub	a0, a4, a0
	sltiu	a2, a4, 10
	mul	a4, s1, a7
	ori	a0, a0, 48
	sb	a0, 0(a1)
	and	a2, a2, a3
	addi	t1, t1, 1
	addi	a1, a1, -1
	beqz	a2, .LBB0_9
# %bb.10:
	addi	a2, t1, 24
	addi	a0, sp, 72
	sub	a1, a0, t1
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
	li	s0, 0
	and	a4, a0, s2
	li	a0, 10
	sb	a0, 95(sp)
	li	t1, -23
	addi	a1, sp, 94
	lui	a3, 838861
	addi	a7, a3, -819
	addi	a6, a3, -820
.LBB0_11:                               # =>This Inner Loop Header: Depth=1
	srli	s1, a4, 1
	slli	a5, s0, 31
	or	a5, a5, s1
	srli	a3, s0, 1
	add	s1, a5, a3
	sltu	a2, s1, a5
	add	a2, a2, s1
	mulhu	s1, a2, a7
	srli	t0, s1, 2
	andi	s1, s1, -4
	add	t0, t0, s1
	sub	a2, a2, t0
	sub	s1, a5, a2
	mul	t0, s1, a6
	mulhu	a0, s1, a7
	add	a0, a0, t0
	sltu	a2, a5, a2
	sub	a3, a3, a2
	mul	a2, a3, a7
	seqz	a3, s0
	add	s0, a0, a2
	slli	a0, s1, 1
	sub	a0, a4, a0
	sltiu	a2, a4, 10
	mul	a4, s1, a7
	ori	a0, a0, 48
	sb	a0, 0(a1)
	and	a2, a2, a3
	addi	t1, t1, 1
	addi	a1, a1, -1
	beqz	a2, .LBB0_11
# %bb.12:
	addi	a2, t1, 24
	addi	a0, sp, 72
	sub	a1, a0, t1
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(fv+4)
	flw	fa5, %lo(fv+4)(a0)
	li	s0, 0
	fsqrt.s	fa5, fa5
	fmv.x.w	a4, fa5
	li	a0, 10
	sb	a0, 95(sp)
	li	t1, -23
	addi	a1, sp, 94
	lui	a3, 838861
	addi	a7, a3, -819
	addi	a6, a3, -820
.LBB0_13:                               # =>This Inner Loop Header: Depth=1
	srli	s1, a4, 1
	slli	a5, s0, 31
	or	a5, a5, s1
	srli	a3, s0, 1
	add	s1, a5, a3
	sltu	a2, s1, a5
	add	a2, a2, s1
	mulhu	s1, a2, a7
	srli	t0, s1, 2
	andi	s1, s1, -4
	add	t0, t0, s1
	sub	a2, a2, t0
	sub	s1, a5, a2
	mul	t0, s1, a6
	mulhu	a0, s1, a7
	add	a0, a0, t0
	sltu	a2, a5, a2
	sub	a3, a3, a2
	mul	a2, a3, a7
	seqz	a3, s0
	add	s0, a0, a2
	slli	a0, s1, 1
	sub	a0, a4, a0
	sltiu	a2, a4, 10
	mul	a4, s1, a7
	ori	a0, a0, 48
	sb	a0, 0(a1)
	and	a2, a2, a3
	addi	t1, t1, 1
	addi	a1, a1, -1
	beqz	a2, .LBB0_13
# %bb.14:
	addi	a2, t1, 24
	addi	a0, sp, 72
	sub	a1, a0, t1
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(dv+8)
	fld	fa5, %lo(dv+8)(a0)
	fsd	fa5, 40(sp)
	lw	a0, 40(sp)
	li	s0, 0
	and	a4, a0, s2
	li	a0, 10
	sb	a0, 95(sp)
	li	t1, -23
	addi	a1, sp, 94
	lui	a3, 838861
	addi	a7, a3, -819
	addi	a6, a3, -820
.LBB0_15:                               # =>This Inner Loop Header: Depth=1
	srli	s1, a4, 1
	slli	a5, s0, 31
	or	a5, a5, s1
	srli	a3, s0, 1
	add	s1, a5, a3
	sltu	a2, s1, a5
	add	a2, a2, s1
	mulhu	s1, a2, a7
	srli	t0, s1, 2
	andi	s1, s1, -4
	add	t0, t0, s1
	sub	a2, a2, t0
	sub	s1, a5, a2
	mul	t0, s1, a6
	mulhu	a0, s1, a7
	add	a0, a0, t0
	sltu	a2, a5, a2
	sub	a3, a3, a2
	mul	a2, a3, a7
	seqz	a3, s0
	add	s0, a0, a2
	slli	a0, s1, 1
	sub	a0, a4, a0
	sltiu	a2, a4, 10
	mul	a4, s1, a7
	ori	a0, a0, 48
	sb	a0, 0(a1)
	and	a2, a2, a3
	addi	t1, t1, 1
	addi	a1, a1, -1
	beqz	a2, .LBB0_15
# %bb.16:
	addi	a2, t1, 24
	addi	a0, sp, 72
	sub	a1, a0, t1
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
	li	s0, 0
	and	a4, a0, s2
	li	a0, 10
	sb	a0, 95(sp)
	li	t1, -23
	addi	a1, sp, 94
	lui	a3, 838861
	addi	a7, a3, -819
	addi	a6, a3, -820
.LBB0_17:                               # =>This Inner Loop Header: Depth=1
	srli	s1, a4, 1
	slli	a5, s0, 31
	or	a5, a5, s1
	srli	a3, s0, 1
	add	s1, a5, a3
	sltu	a2, s1, a5
	add	a2, a2, s1
	mulhu	s1, a2, a7
	srli	t0, s1, 2
	andi	s1, s1, -4
	add	t0, t0, s1
	sub	a2, a2, t0
	sub	s1, a5, a2
	mul	t0, s1, a6
	mulhu	a0, s1, a7
	add	a0, a0, t0
	sltu	a2, a5, a2
	sub	a3, a3, a2
	mul	a2, a3, a7
	seqz	a3, s0
	add	s0, a0, a2
	slli	a0, s1, 1
	sub	a0, a4, a0
	sltiu	a2, a4, 10
	mul	a4, s1, a7
	ori	a0, a0, 48
	sb	a0, 0(a1)
	and	a2, a2, a3
	addi	t1, t1, 1
	addi	a1, a1, -1
	beqz	a2, .LBB0_17
# %bb.18:
	addi	a2, t1, 24
	addi	a0, sp, 72
	sub	a1, a0, t1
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
	li	s0, 0
	and	a4, a0, s2
	li	a0, 10
	sb	a0, 95(sp)
	li	t1, -23
	addi	a1, sp, 94
	lui	a3, 838861
	addi	a7, a3, -819
	addi	a6, a3, -820
.LBB0_19:                               # =>This Inner Loop Header: Depth=1
	srli	s1, a4, 1
	slli	a5, s0, 31
	or	a5, a5, s1
	srli	a3, s0, 1
	add	s1, a5, a3
	sltu	a2, s1, a5
	add	a2, a2, s1
	mulhu	s1, a2, a7
	srli	t0, s1, 2
	andi	s1, s1, -4
	add	t0, t0, s1
	sub	a2, a2, t0
	sub	s1, a5, a2
	mul	t0, s1, a6
	mulhu	a0, s1, a7
	add	a0, a0, t0
	sltu	a2, a5, a2
	sub	a3, a3, a2
	mul	a2, a3, a7
	seqz	a3, s0
	add	s0, a0, a2
	slli	a0, s1, 1
	sub	a0, a4, a0
	sltiu	a2, a4, 10
	mul	a4, s1, a7
	ori	a0, a0, 48
	sb	a0, 0(a1)
	and	a2, a2, a3
	addi	t1, t1, 1
	addi	a1, a1, -1
	beqz	a2, .LBB0_19
# %bb.20:
	addi	a2, t1, 24
	addi	a0, sp, 72
	sub	a1, a0, t1
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(dv+24)
	fld	fa5, %lo(dv+24)(a0)
	lui	a0, %hi(.LCPI0_4)
	fld	fa4, %lo(.LCPI0_4)(a0)
	li	s0, 0
	fdiv.d	fa5, fa5, fa4
	fcvt.w.d	a4, fa5, rtz
	li	a0, 10
	sb	a0, 95(sp)
	li	t1, -23
	addi	a1, sp, 94
	lui	a3, 838861
	addi	a7, a3, -819
	addi	a6, a3, -820
.LBB0_21:                               # =>This Inner Loop Header: Depth=1
	srli	s1, a4, 1
	slli	a5, s0, 31
	or	a5, a5, s1
	srli	a3, s0, 1
	add	s1, a5, a3
	sltu	a2, s1, a5
	add	a2, a2, s1
	mulhu	s1, a2, a7
	srli	t0, s1, 2
	andi	s1, s1, -4
	add	t0, t0, s1
	sub	a2, a2, t0
	sub	s1, a5, a2
	mul	t0, s1, a6
	mulhu	a0, s1, a7
	add	a0, a0, t0
	sltu	a2, a5, a2
	sub	a3, a3, a2
	mul	a2, a3, a7
	seqz	a3, s0
	add	s0, a0, a2
	slli	a0, s1, 1
	sub	a0, a4, a0
	sltiu	a2, a4, 10
	mul	a4, s1, a7
	ori	a0, a0, 48
	sb	a0, 0(a1)
	and	a2, a2, a3
	addi	t1, t1, 1
	addi	a1, a1, -1
	beqz	a2, .LBB0_21
# %bb.22:
	addi	a2, t1, 24
	addi	a0, sp, 72
	sub	a1, a0, t1
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(fv+8)
	flw	fa5, %lo(fv+8)(a0)
	li	s0, 0
	fcvt.w.s	a4, fa5, rtz
	li	a0, 10
	sb	a0, 95(sp)
	li	t1, -23
	addi	a1, sp, 94
	lui	a3, 838861
	addi	a7, a3, -819
	addi	a6, a3, -820
.LBB0_23:                               # =>This Inner Loop Header: Depth=1
	srli	s1, a4, 1
	slli	a5, s0, 31
	or	a5, a5, s1
	srli	a3, s0, 1
	add	s1, a5, a3
	sltu	a2, s1, a5
	add	a2, a2, s1
	mulhu	s1, a2, a7
	srli	t0, s1, 2
	andi	s1, s1, -4
	add	t0, t0, s1
	sub	a2, a2, t0
	sub	s1, a5, a2
	mul	t0, s1, a6
	mulhu	a0, s1, a7
	add	a0, a0, t0
	sltu	a2, a5, a2
	sub	a3, a3, a2
	mul	a2, a3, a7
	seqz	a3, s0
	add	s0, a0, a2
	slli	a0, s1, 1
	sub	a0, a4, a0
	sltiu	a2, a4, 10
	mul	a4, s1, a7
	ori	a0, a0, 48
	sb	a0, 0(a1)
	and	a2, a2, a3
	addi	t1, t1, 1
	addi	a1, a1, -1
	beqz	a2, .LBB0_23
# %bb.24:
	addi	a2, t1, 24
	addi	a0, sp, 72
	sub	a1, a0, t1
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(fv+4)
	flw	fa5, %lo(fv+4)(a0)
	li	s0, 0
	fcvt.w.s	a4, fa5, rtz
	li	a0, 10
	sb	a0, 95(sp)
	li	t1, -23
	addi	a1, sp, 94
	lui	a3, 838861
	addi	a7, a3, -819
	addi	a6, a3, -820
.LBB0_25:                               # =>This Inner Loop Header: Depth=1
	srli	s1, a4, 1
	slli	a5, s0, 31
	or	a5, a5, s1
	srli	a3, s0, 1
	add	s1, a5, a3
	sltu	a2, s1, a5
	add	a2, a2, s1
	mulhu	s1, a2, a7
	srli	t0, s1, 2
	andi	s1, s1, -4
	add	t0, t0, s1
	sub	a2, a2, t0
	sub	s1, a5, a2
	mul	t0, s1, a6
	mulhu	a0, s1, a7
	add	a0, a0, t0
	sltu	a2, a5, a2
	sub	a3, a3, a2
	mul	a2, a3, a7
	seqz	a3, s0
	add	s0, a0, a2
	slli	a0, s1, 1
	sub	a0, a4, a0
	sltiu	a2, a4, 10
	mul	a4, s1, a7
	ori	a0, a0, 48
	sb	a0, 0(a1)
	and	a2, a2, a3
	addi	t1, t1, 1
	addi	a1, a1, -1
	beqz	a2, .LBB0_25
# %bb.26:
	addi	a2, t1, 24
	addi	a0, sp, 72
	sub	a1, a0, t1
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
	li	s0, 0
	and	a4, a0, s2
	li	a0, 10
	sb	a0, 95(sp)
	li	t1, -23
	addi	a1, sp, 94
	lui	a3, 838861
	addi	a7, a3, -819
	addi	a6, a3, -820
.LBB0_27:                               # =>This Inner Loop Header: Depth=1
	srli	s1, a4, 1
	slli	a5, s0, 31
	or	a5, a5, s1
	srli	a3, s0, 1
	add	s1, a5, a3
	sltu	a2, s1, a5
	add	a2, a2, s1
	mulhu	s1, a2, a7
	srli	t0, s1, 2
	andi	s1, s1, -4
	add	t0, t0, s1
	sub	a2, a2, t0
	sub	s1, a5, a2
	mul	t0, s1, a6
	mulhu	a0, s1, a7
	add	a0, a0, t0
	sltu	a2, a5, a2
	sub	a3, a3, a2
	mul	a2, a3, a7
	seqz	a3, s0
	add	s0, a0, a2
	slli	a0, s1, 1
	sub	a0, a4, a0
	sltiu	a2, a4, 10
	mul	a4, s1, a7
	ori	a0, a0, 48
	sb	a0, 0(a1)
	and	a2, a2, a3
	addi	t1, t1, 1
	addi	a1, a1, -1
	beqz	a2, .LBB0_27
# %bb.28:
	addi	a2, t1, 24
	addi	a0, sp, 72
	sub	a1, a0, t1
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
	li	s0, 0
	fmv.x.w	a4, fa0
	li	a0, 10
	sb	a0, 95(sp)
	li	t1, -23
	addi	a1, sp, 94
	lui	a3, 838861
	addi	a7, a3, -819
	addi	a6, a3, -820
.LBB0_29:                               # =>This Inner Loop Header: Depth=1
	srli	s1, a4, 1
	slli	a5, s0, 31
	or	a5, a5, s1
	srli	a3, s0, 1
	add	s1, a5, a3
	sltu	a2, s1, a5
	add	a2, a2, s1
	mulhu	s1, a2, a7
	srli	t0, s1, 2
	andi	s1, s1, -4
	add	t0, t0, s1
	sub	a2, a2, t0
	sub	s1, a5, a2
	mul	t0, s1, a6
	mulhu	a0, s1, a7
	add	a0, a0, t0
	sltu	a2, a5, a2
	sub	a3, a3, a2
	mul	a2, a3, a7
	seqz	a3, s0
	add	s0, a0, a2
	slli	a0, s1, 1
	sub	a0, a4, a0
	sltiu	a2, a4, 10
	mul	a4, s1, a7
	ori	a0, a0, 48
	sb	a0, 0(a1)
	and	a2, a2, a3
	addi	t1, t1, 1
	addi	a1, a1, -1
	beqz	a2, .LBB0_29
# %bb.30:
	addi	a2, t1, 24
	addi	a0, sp, 72
	sub	a1, a0, t1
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
	li	s0, 0
	and	a4, a0, s2
	li	a0, 10
	sb	a0, 95(sp)
	li	t1, -23
	addi	a1, sp, 94
	lui	a3, 838861
	addi	a7, a3, -819
	addi	a6, a3, -820
.LBB0_31:                               # =>This Inner Loop Header: Depth=1
	srli	s1, a4, 1
	slli	a5, s0, 31
	or	a5, a5, s1
	srli	a3, s0, 1
	add	s1, a5, a3
	sltu	a2, s1, a5
	add	a2, a2, s1
	mulhu	s1, a2, a7
	srli	t0, s1, 2
	andi	s1, s1, -4
	add	t0, t0, s1
	sub	a2, a2, t0
	sub	s1, a5, a2
	mul	t0, s1, a6
	mulhu	a0, s1, a7
	add	a0, a0, t0
	sltu	a2, a5, a2
	sub	a3, a3, a2
	mul	a2, a3, a7
	seqz	a3, s0
	add	s0, a0, a2
	slli	a0, s1, 1
	sub	a0, a4, a0
	sltiu	a2, a4, 10
	mul	a4, s1, a7
	ori	a0, a0, 48
	sb	a0, 0(a1)
	and	a2, a2, a3
	addi	t1, t1, 1
	addi	a1, a1, -1
	beqz	a2, .LBB0_31
# %bb.32:
	addi	a2, t1, 24
	addi	a0, sp, 72
	sub	a1, a0, t1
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
	li	s0, 0
	and	a4, a0, s2
	li	a0, 10
	sb	a0, 95(sp)
	li	t1, -23
	addi	a1, sp, 94
	lui	a3, 838861
	addi	a7, a3, -819
	addi	a6, a3, -820
.LBB0_33:                               # =>This Inner Loop Header: Depth=1
	srli	s1, a4, 1
	slli	a5, s0, 31
	or	a5, a5, s1
	srli	a3, s0, 1
	add	s1, a5, a3
	sltu	a2, s1, a5
	add	a2, a2, s1
	mulhu	s1, a2, a7
	srli	t0, s1, 2
	andi	s1, s1, -4
	add	t0, t0, s1
	sub	a2, a2, t0
	sub	s1, a5, a2
	mul	t0, s1, a6
	mulhu	a0, s1, a7
	add	a0, a0, t0
	sltu	a2, a5, a2
	sub	a3, a3, a2
	mul	a2, a3, a7
	seqz	a3, s0
	add	s0, a0, a2
	slli	a0, s1, 1
	sub	a0, a4, a0
	sltiu	a2, a4, 10
	mul	a4, s1, a7
	ori	a0, a0, 48
	sb	a0, 0(a1)
	and	a2, a2, a3
	addi	t1, t1, 1
	addi	a1, a1, -1
	beqz	a2, .LBB0_33
# %bb.34:
	addi	a2, t1, 24
	addi	a0, sp, 72
	sub	a1, a0, t1
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(dv+16)
	fld	fa5, %lo(dv+16)(a0)
	li	s0, 0
	fcvt.s.d	fa5, fa5
	fmv.x.w	a4, fa5
	li	a0, 10
	sb	a0, 95(sp)
	li	t1, -23
	addi	a1, sp, 94
	lui	a3, 838861
	addi	a7, a3, -819
	addi	a6, a3, -820
.LBB0_35:                               # =>This Inner Loop Header: Depth=1
	srli	s1, a4, 1
	slli	a5, s0, 31
	or	a5, a5, s1
	srli	a3, s0, 1
	add	s1, a5, a3
	sltu	a2, s1, a5
	add	a2, a2, s1
	mulhu	s1, a2, a7
	srli	t0, s1, 2
	andi	s1, s1, -4
	add	t0, t0, s1
	sub	a2, a2, t0
	sub	s1, a5, a2
	mul	t0, s1, a6
	mulhu	a0, s1, a7
	add	a0, a0, t0
	sltu	a2, a5, a2
	sub	a3, a3, a2
	mul	a2, a3, a7
	seqz	a3, s0
	add	s0, a0, a2
	slli	a0, s1, 1
	sub	a0, a4, a0
	sltiu	a2, a4, 10
	mul	a4, s1, a7
	ori	a0, a0, 48
	sb	a0, 0(a1)
	and	a2, a2, a3
	addi	t1, t1, 1
	addi	a1, a1, -1
	beqz	a2, .LBB0_35
# %bb.36:
	addi	a2, t1, 24
	addi	a0, sp, 72
	sub	a1, a0, t1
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
	li	s0, 0
	and	a4, a0, s2
	li	a0, 10
	sb	a0, 95(sp)
	li	t0, -23
	addi	a1, sp, 94
	lui	a3, 838861
	addi	a7, a3, -819
	addi	a6, a3, -820
.LBB0_39:                               # =>This Inner Loop Header: Depth=1
	srli	s1, a4, 1
	slli	a5, s0, 31
	or	a5, a5, s1
	srli	a3, s0, 1
	add	s1, a5, a3
	sltu	a2, s1, a5
	add	a2, a2, s1
	mulhu	s1, a2, a7
	srli	a0, s1, 2
	andi	s1, s1, -4
	add	a0, a0, s1
	sub	a2, a2, a0
	sub	a0, a5, a2
	mul	t1, a0, a6
	mulhu	s1, a0, a7
	add	t1, t1, s1
	sltu	a2, a5, a2
	sub	a3, a3, a2
	mul	a2, a3, a7
	seqz	a3, s0
	add	s0, t1, a2
	slli	a2, a0, 1
	sub	a2, a4, a2
	sltiu	a4, a4, 10
	mul	a0, a0, a7
	ori	a2, a2, 48
	sb	a2, 0(a1)
	and	a3, a3, a4
	addi	t0, t0, 1
	addi	a1, a1, -1
	mv	a4, a0
	beqz	a3, .LBB0_39
# %bb.40:
	li	a3, 0
	addi	a2, t0, 24
	addi	a0, sp, 72
	sub	a1, a0, t0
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
	lw	ra, 108(sp)                     # 4-byte Folded Reload
	lw	s0, 104(sp)                     # 4-byte Folded Reload
	lw	s1, 100(sp)                     # 4-byte Folded Reload
	lw	s2, 96(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 112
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
