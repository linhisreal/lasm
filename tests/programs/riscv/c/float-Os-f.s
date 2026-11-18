# exit: 4
	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_c2p0_zicsr2p0"
	.file	"float.c"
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
	li	s0, 0
	li	s2, 0
	lui	a0, %hi(dv)
	addi	s1, a0, %lo(dv)
	addi	s3, s1, 40
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	lw	a1, 4(s1)
	lw	a0, 0(s1)
	lw	a2, 0(s1)
	lw	a3, 4(s1)
	call	__muldf3
	mv	a2, s0
	mv	a3, s2
	call	__adddf3
	addi	s1, s1, 8
	mv	s0, a0
	mv	s2, a1
	bne	s1, s3, .LBB0_1
# %bb.2:
	li	s2, 0
	li	s3, -1
	li	s4, 10
	sb	s4, 27(sp)
	li	s5, -23
	addi	s1, sp, 26
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s2
	li	a3, 0
	call	__udivdi3
	seqz	a2, s2
	mul	a3, a0, s4
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s5, s5, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s2, a1
	beqz	a2, .LBB0_3
# %bb.4:
	addi	a2, s5, 24
	addi	a0, sp, 4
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
	li	s2, 0
	fmv.x.w	s0, fa5
	li	s4, 10
	sb	s4, 27(sp)
	li	s5, -23
	addi	s1, sp, 26
.LBB0_7:                                # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s2
	li	a3, 0
	call	__udivdi3
	seqz	a2, s2
	mul	a3, a0, s4
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s5, s5, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s2, a1
	beqz	a2, .LBB0_7
# %bb.8:
	addi	a2, s5, 24
	addi	a0, sp, 4
	sub	a1, a0, s5
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(dv)
	addi	a0, a0, %lo(dv)
	lw	s0, 16(a0)
	lw	s1, 20(a0)
	mv	a0, s0
	mv	a1, s1
	mv	a2, s0
	mv	a3, s1
	call	__adddf3
	lui	a3, 786560
	li	a2, 0
	call	__adddf3
	mv	a2, s0
	mv	a3, s1
	call	__muldf3
	lui	a3, 261632
	li	a2, 0
	call	__adddf3
	lui	a3, 262592
	li	a2, 0
	call	__divdf3
	li	s2, 0
	and	s0, a0, s3
	li	s4, 10
	sb	s4, 27(sp)
	li	s5, -23
	addi	s1, sp, 26
.LBB0_9:                                # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s2
	li	a3, 0
	call	__udivdi3
	seqz	a2, s2
	mul	a3, a0, s4
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s5, s5, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s2, a1
	beqz	a2, .LBB0_9
# %bb.10:
	addi	a2, s5, 24
	addi	a0, sp, 4
	sub	a1, a0, s5
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(dv)
	addi	a1, a0, %lo(dv)
	lw	a0, 24(a1)
	lw	a1, 28(a1)
	call	sqrt
	li	s2, 0
	and	s0, a0, s3
	li	s4, 10
	sb	s4, 27(sp)
	li	s5, -23
	addi	s1, sp, 26
.LBB0_11:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s2
	li	a3, 0
	call	__udivdi3
	seqz	a2, s2
	mul	a3, a0, s4
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s5, s5, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s2, a1
	beqz	a2, .LBB0_11
# %bb.12:
	addi	a2, s5, 24
	addi	a0, sp, 4
	sub	a1, a0, s5
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(fv+4)
	flw	fa5, %lo(fv+4)(a0)
	li	s2, 0
	fsqrt.s	fa5, fa5
	fmv.x.w	s0, fa5
	li	s4, 10
	sb	s4, 27(sp)
	li	s5, -23
	addi	s1, sp, 26
.LBB0_13:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s2
	li	a3, 0
	call	__udivdi3
	seqz	a2, s2
	mul	a3, a0, s4
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s5, s5, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s2, a1
	beqz	a2, .LBB0_13
# %bb.14:
	addi	a2, s5, 24
	addi	a0, sp, 4
	sub	a1, a0, s5
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(dv)
	addi	a0, a0, %lo(dv)
	lw	zero, 12(a0)
	lw	a0, 8(a0)
	li	s2, 0
	and	s0, a0, s3
	li	s4, 10
	sb	s4, 27(sp)
	li	s5, -23
	addi	s1, sp, 26
.LBB0_15:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s2
	li	a3, 0
	call	__udivdi3
	seqz	a2, s2
	mul	a3, a0, s4
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s5, s5, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s2, a1
	beqz	a2, .LBB0_15
# %bb.16:
	addi	a2, s5, 24
	addi	a0, sp, 4
	sub	a1, a0, s5
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a2, %hi(dv)
	lw	a1, %lo(dv+4)(a2)
	lw	a0, %lo(dv)(a2)
	addi	a3, a2, %lo(dv)
	lw	a2, 8(a3)
	lw	a3, 12(a3)
	call	fmin
	li	s2, 0
	and	s0, a0, s3
	li	s4, 10
	sb	s4, 27(sp)
	li	s5, -23
	addi	s1, sp, 26
.LBB0_17:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s2
	li	a3, 0
	call	__udivdi3
	seqz	a2, s2
	mul	a3, a0, s4
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s5, s5, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s2, a1
	beqz	a2, .LBB0_17
# %bb.18:
	addi	a2, s5, 24
	addi	a0, sp, 4
	sub	a1, a0, s5
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a2, %hi(dv)
	lw	a1, %lo(dv+4)(a2)
	lw	a0, %lo(dv)(a2)
	addi	a3, a2, %lo(dv)
	lw	a2, 8(a3)
	lw	a3, 12(a3)
	call	fmax
	li	s2, 0
	and	s0, a0, s3
	li	s4, 10
	sb	s4, 27(sp)
	li	s5, -23
	addi	s1, sp, 26
.LBB0_19:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s2
	li	a3, 0
	call	__udivdi3
	seqz	a2, s2
	mul	a3, a0, s4
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s5, s5, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s2, a1
	beqz	a2, .LBB0_19
# %bb.20:
	addi	a2, s5, 24
	addi	a0, sp, 4
	sub	a1, a0, s5
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(dv)
	addi	a1, a0, %lo(dv)
	lw	a0, 24(a1)
	lw	a1, 28(a1)
	lui	a3, 262272
	li	a2, 0
	call	__divdf3
	call	__fixdfsi
	mv	s2, a0
	li	s1, 0
	li	s4, 10
	sb	s4, 27(sp)
	li	s5, -23
	addi	s0, sp, 26
.LBB0_21:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s2
	mv	a1, s1
	li	a3, 0
	call	__udivdi3
	seqz	a2, s1
	mul	a3, a0, s4
	sub	a3, s2, a3
	ori	a3, a3, 48
	sb	a3, 0(s0)
	sltiu	a3, s2, 10
	and	a2, a2, a3
	addi	s5, s5, 1
	addi	s0, s0, -1
	mv	s2, a0
	mv	s1, a1
	beqz	a2, .LBB0_21
# %bb.22:
	addi	a2, s5, 24
	addi	a0, sp, 4
	sub	a1, a0, s5
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(fv+8)
	flw	fa5, %lo(fv+8)(a0)
	li	s2, 0
	fcvt.w.s	s0, fa5, rtz
	li	s4, 10
	sb	s4, 27(sp)
	li	s5, -23
	addi	s1, sp, 26
.LBB0_23:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s2
	li	a3, 0
	call	__udivdi3
	seqz	a2, s2
	mul	a3, a0, s4
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s5, s5, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s2, a1
	beqz	a2, .LBB0_23
# %bb.24:
	addi	a2, s5, 24
	addi	a0, sp, 4
	sub	a1, a0, s5
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(fv+4)
	flw	fa5, %lo(fv+4)(a0)
	li	s2, 0
	fcvt.w.s	s0, fa5, rtz
	li	s4, 10
	sb	s4, 27(sp)
	li	s5, -23
	addi	s1, sp, 26
.LBB0_25:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s2
	li	a3, 0
	call	__udivdi3
	seqz	a2, s2
	mul	a3, a0, s4
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s5, s5, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s2, a1
	beqz	a2, .LBB0_25
# %bb.26:
	addi	a2, s5, 24
	addi	a0, sp, 4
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
	li	s2, 0
	and	s0, a0, s3
	li	s4, 10
	sb	s4, 27(sp)
	li	s5, -23
	addi	s1, sp, 26
.LBB0_27:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s2
	li	a3, 0
	call	__udivdi3
	seqz	a2, s2
	mul	a3, a0, s4
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s5, s5, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s2, a1
	beqz	a2, .LBB0_27
# %bb.28:
	addi	a2, s5, 24
	addi	a0, sp, 4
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
	li	s2, 0
	fmv.x.w	s0, fa0
	li	s4, 10
	sb	s4, 27(sp)
	li	s5, -23
	addi	s1, sp, 26
.LBB0_29:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s2
	li	a3, 0
	call	__udivdi3
	seqz	a2, s2
	mul	a3, a0, s4
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s5, s5, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s2, a1
	beqz	a2, .LBB0_29
# %bb.30:
	addi	a2, s5, 24
	addi	a0, sp, 4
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
	li	s2, 0
	and	s0, a0, s3
	li	s4, 10
	sb	s4, 27(sp)
	li	s5, -23
	addi	s1, sp, 26
.LBB0_31:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s2
	li	a3, 0
	call	__udivdi3
	seqz	a2, s2
	mul	a3, a0, s4
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s5, s5, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s2, a1
	beqz	a2, .LBB0_31
# %bb.32:
	addi	a2, s5, 24
	addi	a0, sp, 4
	sub	a1, a0, s5
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(fv)
	flw	fa0, %lo(fv)(a0)
	call	__extendsfdf2
	li	s2, 0
	and	s0, a0, s3
	li	s4, 10
	sb	s4, 27(sp)
	li	s5, -23
	addi	s1, sp, 26
.LBB0_33:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s2
	li	a3, 0
	call	__udivdi3
	seqz	a2, s2
	mul	a3, a0, s4
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s5, s5, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s2, a1
	beqz	a2, .LBB0_33
# %bb.34:
	addi	a2, s5, 24
	addi	a0, sp, 4
	sub	a1, a0, s5
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(dv)
	addi	a1, a0, %lo(dv)
	lw	a0, 16(a1)
	lw	a1, 20(a1)
	call	__truncdfsf2
	li	s5, 0
	fmv.x.w	s0, fa0
	li	s4, 10
	sb	s4, 27(sp)
	li	s2, -23
	addi	s1, sp, 26
.LBB0_35:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s5
	li	a3, 0
	call	__udivdi3
	seqz	a2, s5
	mul	a3, a0, s4
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s2, s2, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s5, a1
	beqz	a2, .LBB0_35
# %bb.36:
	li	s0, 0
	addi	a2, s2, 24
	addi	a0, sp, 4
	sub	a1, a0, s2
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(scaled)
	addi	s1, a0, %lo(scaled)
	lui	s5, %hi(dv)
	addi	s6, s5, %lo(dv)
	li	s7, 8
.LBB0_37:                               # =>This Inner Loop Header: Depth=1
	mv	a0, s0
	call	__floatsidf
	lw	a3, %lo(dv+4)(s5)
	lw	a2, %lo(dv)(s5)
	lw	s4, 32(s6)
	lw	s2, 36(s6)
	call	__muldf3
	mv	a2, s4
	mv	a3, s2
	call	__adddf3
	sw	a1, 4(s1)
	sw	a0, 0(s1)
	addi	s0, s0, 1
	addi	s1, s1, 8
	bne	s0, s7, .LBB0_37
# %bb.38:
	lui	a0, %hi(scaled+56)
	lw	a0, %lo(scaled+56)(a0)
	li	s4, 0
	and	s0, a0, s3
	li	s3, 10
	sb	s3, 27(sp)
	li	s2, -23
	addi	s1, sp, 26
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
	li	s0, 0
	addi	a2, s2, 24
	addi	a0, sp, 4
	sub	a1, a0, s2
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(dv)
	addi	s1, a0, %lo(dv)
	addi	s2, s1, 48
.LBB0_41:                               # =>This Inner Loop Header: Depth=1
	lw	a0, 0(s1)
	lw	a1, 4(s1)
	lui	a3, 261888
	li	a2, 0
	call	__gtdf2
	sgtz	a0, a0
	addi	s1, s1, 8
	add	s0, s0, a0
	bne	s1, s2, .LBB0_41
# %bb.42:
	lui	a0, %hi(dv)
	addi	a3, a0, %lo(dv)
	lw	a1, 44(a3)
	lw	a0, 40(a3)
	lw	a2, 40(a3)
	lw	a3, 44(a3)
	call	__divdf3
	mv	s2, a0
	mv	s1, a1
	mv	a2, a0
	mv	a3, a1
	call	__unorddf2
	snez	a0, a0
	add	s0, s0, a0
	mv	a0, s2
	mv	a1, s1
	mv	a2, s2
	mv	a3, s1
	call	__unorddf2
	snez	a0, a0
	addi	a0, a0, -1
	andi	a0, a0, 10
	add	a0, a0, s0
	lw	ra, 60(sp)                      # 4-byte Folded Reload
	lw	s0, 56(sp)                      # 4-byte Folded Reload
	lw	s1, 52(sp)                      # 4-byte Folded Reload
	lw	s2, 48(sp)                      # 4-byte Folded Reload
	lw	s3, 44(sp)                      # 4-byte Folded Reload
	lw	s4, 40(sp)                      # 4-byte Folded Reload
	lw	s5, 36(sp)                      # 4-byte Folded Reload
	lw	s6, 32(sp)                      # 4-byte Folded Reload
	lw	s7, 28(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 64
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
