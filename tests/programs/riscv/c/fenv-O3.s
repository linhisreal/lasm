# exit: 0
	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_c2p0"
	.file	"fenv.c"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	sw	s1, 36(sp)                      # 4-byte Folded Spill
	sw	s2, 32(sp)                      # 4-byte Folded Spill
	sw	s3, 28(sp)                      # 4-byte Folded Spill
	li	a0, 31
	call	fetestexcept
	srai	a4, a0, 31
	li	a1, 10
	sb	a1, 27(sp)
	li	t0, -23
	addi	a2, sp, 26
	lui	a5, 838861
	addi	a7, a5, -819
	addi	a6, a5, -820
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	srli	s0, a0, 1
	slli	a5, a4, 31
	or	a5, a5, s0
	srli	t2, a4, 1
	add	s0, a5, t2
	sltu	a1, s0, a5
	add	a1, a1, s0
	mulhu	s0, a1, a7
	srli	t1, s0, 2
	andi	s0, s0, -4
	add	t1, t1, s0
	sub	a1, a1, t1
	sub	s0, a5, a1
	mul	t1, s0, a6
	mulhu	a3, s0, a7
	add	a3, a3, t1
	sltu	a1, a5, a1
	sub	a1, t2, a1
	mul	a1, a1, a7
	seqz	a4, a4
	add	a1, a1, a3
	slli	a3, s0, 1
	sub	a3, a0, a3
	sltiu	a0, a0, 10
	mul	a5, s0, a7
	ori	a3, a3, 48
	sb	a3, 0(a2)
	and	a3, a4, a0
	addi	t0, t0, 1
	addi	a2, a2, -1
	mv	a0, a5
	mv	a4, a1
	beqz	a3, .LBB0_1
# %bb.2:
	addi	a2, t0, 24
	addi	a0, sp, 4
	sub	a1, a0, t0
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 31
	call	feclearexcept
	lui	a0, %hi(one)
	lw	a1, %lo(one+4)(a0)
	lw	a0, %lo(one)(a0)
	lui	a3, %hi(zero)
	lw	a2, %lo(zero)(a3)
	lw	a3, %lo(zero+4)(a3)
	call	__divdf3
	lui	a2, %hi(sink)
	sw	a1, %lo(sink+4)(a2)
	sw	a0, %lo(sink)(a2)
	li	a0, 31
	call	fetestexcept
	srai	a4, a0, 31
	li	a1, 10
	sb	a1, 27(sp)
	li	t0, -23
	addi	a2, sp, 26
	lui	a5, 838861
	addi	a7, a5, -819
	addi	a6, a5, -820
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	srli	s0, a0, 1
	slli	a5, a4, 31
	or	a5, a5, s0
	srli	t2, a4, 1
	add	s0, a5, t2
	sltu	a1, s0, a5
	add	a1, a1, s0
	mulhu	s0, a1, a7
	srli	t1, s0, 2
	andi	s0, s0, -4
	add	t1, t1, s0
	sub	a1, a1, t1
	sub	s0, a5, a1
	mul	t1, s0, a6
	mulhu	a3, s0, a7
	add	a3, a3, t1
	sltu	a1, a5, a1
	sub	a1, t2, a1
	mul	a1, a1, a7
	seqz	a4, a4
	add	a1, a1, a3
	slli	a3, s0, 1
	sub	a3, a0, a3
	sltiu	a0, a0, 10
	mul	a5, s0, a7
	ori	a3, a3, 48
	sb	a3, 0(a2)
	and	a3, a4, a0
	addi	t0, t0, 1
	addi	a2, a2, -1
	mv	a0, a5
	mv	a4, a1
	beqz	a3, .LBB0_3
# %bb.4:
	addi	a2, t0, 24
	addi	a0, sp, 4
	sub	a1, a0, t0
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 31
	call	feclearexcept
	lui	a3, %hi(zero)
	lw	a1, %lo(zero+4)(a3)
	lw	a0, %lo(zero)(a3)
	lw	a2, %lo(zero)(a3)
	lw	a3, %lo(zero+4)(a3)
	call	__divdf3
	lui	a2, %hi(sink)
	sw	a1, %lo(sink+4)(a2)
	sw	a0, %lo(sink)(a2)
	li	a0, 31
	call	fetestexcept
	srai	a4, a0, 31
	li	a1, 10
	sb	a1, 27(sp)
	li	t0, -23
	addi	a2, sp, 26
	lui	a5, 838861
	addi	a7, a5, -819
	addi	a6, a5, -820
.LBB0_5:                                # =>This Inner Loop Header: Depth=1
	srli	s0, a0, 1
	slli	a5, a4, 31
	or	a5, a5, s0
	srli	t2, a4, 1
	add	s0, a5, t2
	sltu	a1, s0, a5
	add	a1, a1, s0
	mulhu	s0, a1, a7
	srli	t1, s0, 2
	andi	s0, s0, -4
	add	t1, t1, s0
	sub	a1, a1, t1
	sub	s0, a5, a1
	mul	t1, s0, a6
	mulhu	a3, s0, a7
	add	a3, a3, t1
	sltu	a1, a5, a1
	sub	a1, t2, a1
	mul	a1, a1, a7
	seqz	a4, a4
	add	a1, a1, a3
	slli	a3, s0, 1
	sub	a3, a0, a3
	sltiu	a0, a0, 10
	mul	a5, s0, a7
	ori	a3, a3, 48
	sb	a3, 0(a2)
	and	a3, a4, a0
	addi	t0, t0, 1
	addi	a2, a2, -1
	mv	a0, a5
	mv	a4, a1
	beqz	a3, .LBB0_5
# %bb.6:
	addi	a2, t0, 24
	addi	a0, sp, 4
	sub	a1, a0, t0
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 31
	call	feclearexcept
	lui	a3, %hi(big)
	lw	a1, %lo(big+4)(a3)
	lw	a0, %lo(big)(a3)
	lw	a2, %lo(big)(a3)
	lw	a3, %lo(big+4)(a3)
	call	__muldf3
	lui	a2, %hi(sink)
	sw	a1, %lo(sink+4)(a2)
	sw	a0, %lo(sink)(a2)
	li	a0, 31
	call	fetestexcept
	srai	a4, a0, 31
	li	a1, 10
	sb	a1, 27(sp)
	li	t0, -23
	addi	a2, sp, 26
	lui	a5, 838861
	addi	a7, a5, -819
	addi	a6, a5, -820
.LBB0_7:                                # =>This Inner Loop Header: Depth=1
	srli	s0, a0, 1
	slli	a5, a4, 31
	or	a5, a5, s0
	srli	t2, a4, 1
	add	s0, a5, t2
	sltu	a1, s0, a5
	add	a1, a1, s0
	mulhu	s0, a1, a7
	srli	t1, s0, 2
	andi	s0, s0, -4
	add	t1, t1, s0
	sub	a1, a1, t1
	sub	s0, a5, a1
	mul	t1, s0, a6
	mulhu	a3, s0, a7
	add	a3, a3, t1
	sltu	a1, a5, a1
	sub	a1, t2, a1
	mul	a1, a1, a7
	seqz	a4, a4
	add	a1, a1, a3
	slli	a3, s0, 1
	sub	a3, a0, a3
	sltiu	a0, a0, 10
	mul	a5, s0, a7
	ori	a3, a3, 48
	sb	a3, 0(a2)
	and	a3, a4, a0
	addi	t0, t0, 1
	addi	a2, a2, -1
	mv	a0, a5
	mv	a4, a1
	beqz	a3, .LBB0_7
# %bb.8:
	addi	a2, t0, 24
	addi	a0, sp, 4
	sub	a1, a0, t0
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 31
	call	feclearexcept
	lui	a3, %hi(small)
	lw	a1, %lo(small+4)(a3)
	lw	a0, %lo(small)(a3)
	lw	a2, %lo(small)(a3)
	lw	a3, %lo(small+4)(a3)
	call	__muldf3
	lui	a2, %hi(sink)
	sw	a1, %lo(sink+4)(a2)
	sw	a0, %lo(sink)(a2)
	li	a0, 31
	call	fetestexcept
	srai	a4, a0, 31
	li	a1, 10
	sb	a1, 27(sp)
	li	t0, -23
	addi	a2, sp, 26
	lui	a5, 838861
	addi	a7, a5, -819
	addi	a6, a5, -820
.LBB0_9:                                # =>This Inner Loop Header: Depth=1
	srli	s0, a0, 1
	slli	a5, a4, 31
	or	a5, a5, s0
	srli	t2, a4, 1
	add	s0, a5, t2
	sltu	a1, s0, a5
	add	a1, a1, s0
	mulhu	s0, a1, a7
	srli	t1, s0, 2
	andi	s0, s0, -4
	add	t1, t1, s0
	sub	a1, a1, t1
	sub	s0, a5, a1
	mul	t1, s0, a6
	mulhu	a3, s0, a7
	add	a3, a3, t1
	sltu	a1, a5, a1
	sub	a1, t2, a1
	mul	a1, a1, a7
	seqz	a4, a4
	add	a1, a1, a3
	slli	a3, s0, 1
	sub	a3, a0, a3
	sltiu	a0, a0, 10
	mul	a5, s0, a7
	ori	a3, a3, 48
	sb	a3, 0(a2)
	and	a3, a4, a0
	addi	t0, t0, 1
	addi	a2, a2, -1
	mv	a0, a5
	mv	a4, a1
	beqz	a3, .LBB0_9
# %bb.10:
	addi	a2, t0, 24
	addi	a0, sp, 4
	sub	a1, a0, t0
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 31
	call	feclearexcept
	lui	a0, %hi(one)
	lw	a1, %lo(one+4)(a0)
	lw	a0, %lo(one)(a0)
	lui	a3, %hi(third)
	lw	a2, %lo(third)(a3)
	lw	a3, %lo(third+4)(a3)
	call	__divdf3
	lui	a2, %hi(sink)
	sw	a1, %lo(sink+4)(a2)
	sw	a0, %lo(sink)(a2)
	li	a0, 31
	call	fetestexcept
	srai	a4, a0, 31
	li	a1, 10
	sb	a1, 27(sp)
	li	t0, -23
	addi	a2, sp, 26
	lui	a5, 838861
	addi	a7, a5, -819
	addi	a6, a5, -820
.LBB0_11:                               # =>This Inner Loop Header: Depth=1
	srli	s0, a0, 1
	slli	a5, a4, 31
	or	a5, a5, s0
	srli	t2, a4, 1
	add	s0, a5, t2
	sltu	a1, s0, a5
	add	a1, a1, s0
	mulhu	s0, a1, a7
	srli	t1, s0, 2
	andi	s0, s0, -4
	add	t1, t1, s0
	sub	a1, a1, t1
	sub	s0, a5, a1
	mul	t1, s0, a6
	mulhu	a3, s0, a7
	add	a3, a3, t1
	sltu	a1, a5, a1
	sub	a1, t2, a1
	mul	a1, a1, a7
	seqz	a4, a4
	add	a1, a1, a3
	slli	a3, s0, 1
	sub	a3, a0, a3
	sltiu	a0, a0, 10
	mul	a5, s0, a7
	ori	a3, a3, 48
	sb	a3, 0(a2)
	and	a3, a4, a0
	addi	t0, t0, 1
	addi	a2, a2, -1
	mv	a0, a5
	mv	a4, a1
	beqz	a3, .LBB0_11
# %bb.12:
	addi	a2, t0, 24
	addi	a0, sp, 4
	sub	a1, a0, t0
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 31
	call	feclearexcept
	lui	a1, %hi(one)
	lw	a0, %lo(one)(a1)
	lw	a1, %lo(one+4)(a1)
	lui	a2, 524288
	xor	a1, a1, a2
	call	sqrt
	lui	a2, %hi(sink)
	sw	a1, %lo(sink+4)(a2)
	sw	a0, %lo(sink)(a2)
	li	a0, 31
	call	fetestexcept
	srai	a4, a0, 31
	li	a1, 10
	sb	a1, 27(sp)
	li	t0, -23
	addi	a2, sp, 26
	lui	a5, 838861
	addi	a7, a5, -819
	addi	a6, a5, -820
.LBB0_13:                               # =>This Inner Loop Header: Depth=1
	srli	s0, a0, 1
	slli	a5, a4, 31
	or	a5, a5, s0
	srli	t2, a4, 1
	add	s0, a5, t2
	sltu	a1, s0, a5
	add	a1, a1, s0
	mulhu	s0, a1, a7
	srli	t1, s0, 2
	andi	s0, s0, -4
	add	t1, t1, s0
	sub	a1, a1, t1
	sub	s0, a5, a1
	mul	t1, s0, a6
	mulhu	a3, s0, a7
	add	a3, a3, t1
	sltu	a1, a5, a1
	sub	a1, t2, a1
	mul	a1, a1, a7
	seqz	a4, a4
	add	a1, a1, a3
	slli	a3, s0, 1
	sub	a3, a0, a3
	sltiu	a0, a0, 10
	mul	a5, s0, a7
	ori	a3, a3, 48
	sb	a3, 0(a2)
	and	a3, a4, a0
	addi	t0, t0, 1
	addi	a2, a2, -1
	mv	a0, a5
	mv	a4, a1
	beqz	a3, .LBB0_13
# %bb.14:
	addi	a2, t0, 24
	addi	a0, sp, 4
	sub	a1, a0, t0
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 31
	call	feclearexcept
	lui	a1, %hi(big)
	lw	a0, %lo(big)(a1)
	lw	a1, %lo(big+4)(a1)
	call	__truncdfsf2
	lui	a1, %hi(fsink)
	sw	a0, %lo(fsink)(a1)
	li	a0, 31
	call	fetestexcept
	srai	a4, a0, 31
	li	a1, 10
	sb	a1, 27(sp)
	li	t0, -23
	addi	a2, sp, 26
	lui	a5, 838861
	addi	a7, a5, -819
	addi	a6, a5, -820
.LBB0_15:                               # =>This Inner Loop Header: Depth=1
	srli	s0, a0, 1
	slli	a5, a4, 31
	or	a5, a5, s0
	srli	t2, a4, 1
	add	s0, a5, t2
	sltu	a1, s0, a5
	add	a1, a1, s0
	mulhu	s0, a1, a7
	srli	t1, s0, 2
	andi	s0, s0, -4
	add	t1, t1, s0
	sub	a1, a1, t1
	sub	s0, a5, a1
	mul	t1, s0, a6
	mulhu	a3, s0, a7
	add	a3, a3, t1
	sltu	a1, a5, a1
	sub	a1, t2, a1
	mul	a1, a1, a7
	seqz	a4, a4
	add	a1, a1, a3
	slli	a3, s0, 1
	sub	a3, a0, a3
	sltiu	a0, a0, 10
	mul	a5, s0, a7
	ori	a3, a3, 48
	sb	a3, 0(a2)
	and	a3, a4, a0
	addi	t0, t0, 1
	addi	a2, a2, -1
	mv	a0, a5
	mv	a4, a1
	beqz	a3, .LBB0_15
# %bb.16:
	addi	a2, t0, 24
	addi	a0, sp, 4
	sub	a1, a0, t0
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 31
	call	feclearexcept
	lui	a1, %hi(big)
	lw	a0, %lo(big)(a1)
	lw	a1, %lo(big+4)(a1)
	lui	a2, 270378
	addi	a3, a2, 95
	lui	a2, 131072
	call	__muldf3
	call	lrint
	call	__floatsidf
	lui	a2, %hi(sink)
	sw	a1, %lo(sink+4)(a2)
	sw	a0, %lo(sink)(a2)
	li	a0, 31
	call	fetestexcept
	srai	a4, a0, 31
	li	a1, 10
	sb	a1, 27(sp)
	li	t0, -23
	addi	a2, sp, 26
	lui	a5, 838861
	addi	a7, a5, -819
	addi	a6, a5, -820
.LBB0_17:                               # =>This Inner Loop Header: Depth=1
	srli	s0, a0, 1
	slli	a5, a4, 31
	or	a5, a5, s0
	srli	t2, a4, 1
	add	s0, a5, t2
	sltu	a1, s0, a5
	add	a1, a1, s0
	mulhu	s0, a1, a7
	srli	t1, s0, 2
	andi	s0, s0, -4
	add	t1, t1, s0
	sub	a1, a1, t1
	sub	s0, a5, a1
	mul	t1, s0, a6
	mulhu	a3, s0, a7
	add	a3, a3, t1
	sltu	a1, a5, a1
	sub	a1, t2, a1
	mul	a1, a1, a7
	seqz	a4, a4
	add	a1, a1, a3
	slli	a3, s0, 1
	sub	a3, a0, a3
	sltiu	a0, a0, 10
	mul	a5, s0, a7
	ori	a3, a3, 48
	sb	a3, 0(a2)
	and	a3, a4, a0
	addi	t0, t0, 1
	addi	a2, a2, -1
	mv	a0, a5
	mv	a4, a1
	beqz	a3, .LBB0_17
# %bb.18:
	addi	a2, t0, 24
	addi	a0, sp, 4
	sub	a1, a0, t0
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 31
	call	feclearexcept
	lui	a3, %hi(one)
	lw	a1, %lo(one+4)(a3)
	lw	a0, %lo(one)(a3)
	lw	a2, %lo(one)(a3)
	lw	a3, %lo(one+4)(a3)
	call	__adddf3
	lui	a2, %hi(sink)
	sw	a1, %lo(sink+4)(a2)
	sw	a0, %lo(sink)(a2)
	li	a0, 31
	call	fetestexcept
	srai	a4, a0, 31
	li	a1, 10
	sb	a1, 27(sp)
	li	t0, -23
	addi	a2, sp, 26
	lui	a5, 838861
	addi	a7, a5, -819
	addi	a6, a5, -820
.LBB0_19:                               # =>This Inner Loop Header: Depth=1
	srli	s0, a0, 1
	slli	a5, a4, 31
	or	a5, a5, s0
	srli	t2, a4, 1
	add	s0, a5, t2
	sltu	a1, s0, a5
	add	a1, a1, s0
	mulhu	s0, a1, a7
	srli	t1, s0, 2
	andi	s0, s0, -4
	add	t1, t1, s0
	sub	a1, a1, t1
	sub	s0, a5, a1
	mul	t1, s0, a6
	mulhu	a3, s0, a7
	add	a3, a3, t1
	sltu	a1, a5, a1
	sub	a1, t2, a1
	mul	a1, a1, a7
	seqz	a4, a4
	add	a1, a1, a3
	slli	a3, s0, 1
	sub	a3, a0, a3
	sltiu	a0, a0, 10
	mul	a5, s0, a7
	ori	a3, a3, 48
	sb	a3, 0(a2)
	and	a3, a4, a0
	addi	t0, t0, 1
	addi	a2, a2, -1
	mv	a0, a5
	mv	a4, a1
	beqz	a3, .LBB0_19
# %bb.20:
	addi	a2, t0, 24
	addi	a0, sp, 4
	sub	a1, a0, t0
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 31
	call	feclearexcept
	li	a0, 3
	call	fesetround
	call	fegetround
	addi	a0, a0, -3
	seqz	a0, a0
	li	s2, 10
	sb	s2, 27(sp)
	addi	a0, a0, 48
	addi	s3, sp, 26
	sb	a0, 26(sp)
	li	a2, 2
	li	a7, 64
	li	a0, 1
	mv	a1, s3
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(one)
	lw	a1, %lo(one+4)(a0)
	lw	a0, %lo(one)(a0)
	lui	a3, %hi(third)
	lw	a2, %lo(third)(a3)
	lw	a3, %lo(third+4)(a3)
	call	__divdf3
	lui	a2, %hi(sink)
	sw	a1, %lo(sink+4)(a2)
	sw	a0, %lo(sink)(a2)
	li	a0, 31
	call	fetestexcept
	srai	s1, a0, 31
	sb	s2, 27(sp)
	li	t0, -23
	lui	a3, 838861
	addi	a7, a3, -819
	addi	a6, a3, -820
.LBB0_21:                               # =>This Inner Loop Header: Depth=1
	srli	a5, a0, 1
	slli	a4, s1, 31
	or	a4, a4, a5
	srli	a3, s1, 1
	add	a5, a4, a3
	sltu	a2, a5, a4
	add	a2, a2, a5
	mulhu	a5, a2, a7
	srli	s0, a5, 2
	andi	a5, a5, -4
	add	a5, a5, s0
	sub	a2, a2, a5
	sub	a5, a4, a2
	mul	s0, a5, a6
	mulhu	a1, a5, a7
	add	a1, a1, s0
	sltu	a2, a4, a2
	sub	a3, a3, a2
	mul	a2, a3, a7
	seqz	a3, s1
	add	s1, a1, a2
	slli	a1, a5, 1
	sub	a1, a0, a1
	sltiu	a0, a0, 10
	mul	a2, a5, a7
	ori	a1, a1, 48
	sb	a1, 0(s3)
	and	a3, a3, a0
	addi	t0, t0, 1
	addi	s3, s3, -1
	mv	a0, a2
	beqz	a3, .LBB0_21
# %bb.22:
	addi	a2, t0, 24
	addi	a0, sp, 4
	sub	a1, a0, t0
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 31
	call	feclearexcept
	lui	a1, %hi(half)
	lw	a0, %lo(half)(a1)
	lw	a1, %lo(half+4)(a1)
	lui	a3, 262464
	li	a2, 0
	call	__muldf3
	call	lrint
	srai	s0, a0, 31
	li	a1, 10
	sb	a1, 27(sp)
	li	t0, -23
	addi	a2, sp, 26
	lui	a4, 838861
	addi	a7, a4, -819
	addi	a6, a4, -820
.LBB0_23:                               # =>This Inner Loop Header: Depth=1
	srli	s1, a0, 1
	slli	a5, s0, 31
	or	a5, a5, s1
	srli	a4, s0, 1
	add	s1, a5, a4
	sltu	a3, s1, a5
	add	a3, a3, s1
	mulhu	s1, a3, a7
	srli	a1, s1, 2
	andi	s1, s1, -4
	add	a1, a1, s1
	sub	a3, a3, a1
	sub	a1, a5, a3
	mul	t1, a1, a6
	mulhu	s1, a1, a7
	add	t1, t1, s1
	sltu	a3, a5, a3
	sub	a4, a4, a3
	mul	a3, a4, a7
	seqz	a4, s0
	add	s0, t1, a3
	slli	a3, a1, 1
	sub	a3, a0, a3
	sltiu	a0, a0, 10
	mul	a1, a1, a7
	ori	a3, a3, 48
	sb	a3, 0(a2)
	and	a4, a4, a0
	addi	t0, t0, 1
	addi	a2, a2, -1
	mv	a0, a1
	beqz	a4, .LBB0_23
# %bb.24:
	addi	a2, t0, 24
	addi	a0, sp, 4
	sub	a1, a0, t0
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 2
	call	fesetround
	lui	a1, %hi(half)
	lw	a0, %lo(half)(a1)
	lw	a1, %lo(half+4)(a1)
	lui	a3, 786752
	li	a2, 0
	call	__muldf3
	call	lrint
	srai	s0, a0, 31
	li	a1, 10
	sb	a1, 27(sp)
	li	t0, -23
	addi	a2, sp, 26
	lui	a4, 838861
	addi	a7, a4, -819
	addi	a6, a4, -820
.LBB0_25:                               # =>This Inner Loop Header: Depth=1
	srli	s1, a0, 1
	slli	a5, s0, 31
	or	a5, a5, s1
	srli	a4, s0, 1
	add	s1, a5, a4
	sltu	a3, s1, a5
	add	a3, a3, s1
	mulhu	s1, a3, a7
	srli	a1, s1, 2
	andi	s1, s1, -4
	add	a1, a1, s1
	sub	a3, a3, a1
	sub	a1, a5, a3
	mul	t1, a1, a6
	mulhu	s1, a1, a7
	add	t1, t1, s1
	sltu	a3, a5, a3
	sub	a4, a4, a3
	mul	a3, a4, a7
	seqz	a4, s0
	add	s0, t1, a3
	slli	a3, a1, 1
	sub	a3, a0, a3
	sltiu	a0, a0, 10
	mul	a1, a1, a7
	ori	a3, a3, 48
	sb	a3, 0(a2)
	and	a4, a4, a0
	addi	t0, t0, 1
	addi	a2, a2, -1
	mv	a0, a1
	beqz	a4, .LBB0_25
# %bb.26:
	addi	a2, t0, 24
	addi	a0, sp, 4
	sub	a1, a0, t0
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 1
	call	fesetround
	lui	a1, %hi(half)
	lw	a0, %lo(half)(a1)
	lw	a1, %lo(half+4)(a1)
	lui	a3, 262464
	li	a2, 0
	call	__muldf3
	call	lrint
	srai	s0, a0, 31
	li	a1, 10
	sb	a1, 27(sp)
	li	t0, -23
	addi	a2, sp, 26
	lui	a4, 838861
	addi	a7, a4, -819
	addi	a6, a4, -820
.LBB0_27:                               # =>This Inner Loop Header: Depth=1
	srli	s1, a0, 1
	slli	a5, s0, 31
	or	a5, a5, s1
	srli	a4, s0, 1
	add	s1, a5, a4
	sltu	a3, s1, a5
	add	a3, a3, s1
	mulhu	s1, a3, a7
	srli	a1, s1, 2
	andi	s1, s1, -4
	add	a1, a1, s1
	sub	a3, a3, a1
	sub	a1, a5, a3
	mul	t1, a1, a6
	mulhu	s1, a1, a7
	add	t1, t1, s1
	sltu	a3, a5, a3
	sub	a4, a4, a3
	mul	a3, a4, a7
	seqz	a4, s0
	add	s0, t1, a3
	slli	a3, a1, 1
	sub	a3, a0, a3
	sltiu	a0, a0, 10
	mul	a1, a1, a7
	ori	a3, a3, 48
	sb	a3, 0(a2)
	and	a4, a4, a0
	addi	t0, t0, 1
	addi	a2, a2, -1
	mv	a0, a1
	beqz	a4, .LBB0_27
# %bb.28:
	addi	a2, t0, 24
	addi	a0, sp, 4
	sub	a1, a0, t0
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 0
	call	fesetround
	lui	a1, %hi(half)
	lw	a0, %lo(half)(a1)
	lw	a1, %lo(half+4)(a1)
	lui	a3, 262464
	li	a2, 0
	call	__muldf3
	call	lrint
	srai	s0, a0, 31
	li	a1, 10
	sb	a1, 27(sp)
	li	t0, -23
	addi	a2, sp, 26
	lui	a4, 838861
	addi	a7, a4, -819
	addi	a6, a4, -820
.LBB0_29:                               # =>This Inner Loop Header: Depth=1
	srli	s1, a0, 1
	slli	a5, s0, 31
	or	a5, a5, s1
	srli	a4, s0, 1
	add	s1, a5, a4
	sltu	a3, s1, a5
	add	a3, a3, s1
	mulhu	s1, a3, a7
	srli	a1, s1, 2
	andi	s1, s1, -4
	add	a1, a1, s1
	sub	a3, a3, a1
	sub	a1, a5, a3
	mul	t1, a1, a6
	mulhu	s1, a1, a7
	add	t1, t1, s1
	sltu	a3, a5, a3
	sub	a4, a4, a3
	mul	a3, a4, a7
	seqz	a4, s0
	add	s0, t1, a3
	slli	a3, a1, 1
	sub	a3, a0, a3
	sltiu	a0, a0, 10
	mul	a1, a1, a7
	ori	a3, a3, 48
	sb	a3, 0(a2)
	and	a4, a4, a0
	addi	t0, t0, 1
	addi	a2, a2, -1
	mv	a0, a1
	beqz	a4, .LBB0_29
# %bb.30:
	addi	a2, t0, 24
	addi	a0, sp, 4
	sub	a1, a0, t0
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 31
	call	fetestexcept
	srai	s0, a0, 31
	li	a1, 10
	sb	a1, 27(sp)
	li	t0, -23
	addi	a2, sp, 26
	lui	a4, 838861
	addi	a7, a4, -819
	addi	a6, a4, -820
.LBB0_31:                               # =>This Inner Loop Header: Depth=1
	srli	s1, a0, 1
	slli	a5, s0, 31
	or	a5, a5, s1
	srli	a4, s0, 1
	add	s1, a5, a4
	sltu	a3, s1, a5
	add	a3, a3, s1
	mulhu	s1, a3, a7
	srli	a1, s1, 2
	andi	s1, s1, -4
	add	a1, a1, s1
	sub	a3, a3, a1
	sub	a1, a5, a3
	mul	t1, a1, a6
	mulhu	s1, a1, a7
	add	t1, t1, s1
	sltu	a3, a5, a3
	sub	a4, a4, a3
	mul	a3, a4, a7
	seqz	a4, s0
	add	s0, t1, a3
	slli	a3, a1, 1
	sub	a3, a0, a3
	sltiu	a0, a0, 10
	mul	a1, a1, a7
	ori	a3, a3, 48
	sb	a3, 0(a2)
	and	a4, a4, a0
	addi	t0, t0, 1
	addi	a2, a2, -1
	mv	a0, a1
	beqz	a4, .LBB0_31
# %bb.32:
	addi	a2, t0, 24
	addi	a0, sp, 4
	sub	a1, a0, t0
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 31
	call	feclearexcept
	li	a0, 0
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s1, 36(sp)                      # 4-byte Folded Reload
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	lw	s3, 28(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.type	one,@object                     # @one
	.section	.sdata,"aw",@progbits
	.p2align	3, 0x0
one:
	.quad	0x3ff0000000000000              # double 1
	.size	one, 8

	.type	zero,@object                    # @zero
	.section	.sbss,"aw",@nobits
	.p2align	3, 0x0
zero:
	.quad	0x0000000000000000              # double 0
	.size	zero, 8

	.type	sink,@object                    # @sink
	.p2align	3, 0x0
sink:
	.quad	0x0000000000000000              # double 0
	.size	sink, 8

	.type	big,@object                     # @big
	.section	.sdata,"aw",@progbits
	.p2align	3, 0x0
big:
	.quad	0x7fe1ccf385ebc8a0              # double 1.0E+308
	.size	big, 8

	.type	small,@object                   # @small
	.p2align	3, 0x0
small:
	.quad	0x01a56e1fc2f8f359              # double 1.0E-300
	.size	small, 8

	.type	third,@object                   # @third
	.p2align	3, 0x0
third:
	.quad	0x4008000000000000              # double 3
	.size	third, 8

	.type	fsink,@object                   # @fsink
	.section	.sbss,"aw",@nobits
	.p2align	2, 0x0
fsink:
	.word	0x00000000                      # float 0
	.size	fsink, 4

	.type	half,@object                    # @half
	.section	.sdata,"aw",@progbits
	.p2align	3, 0x0
half:
	.quad	0x3fe0000000000000              # double 0.5
	.size	half, 8

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym one
	.addrsig_sym zero
	.addrsig_sym sink
	.addrsig_sym big
	.addrsig_sym small
	.addrsig_sym third
	.addrsig_sym fsink
	.addrsig_sym half
