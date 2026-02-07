# exit: 4
	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_c2p0"
	.file	"float.c"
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
	lui	a4, %hi(dv)
	lw	a1, %lo(dv+4)(a4)
	lw	a0, %lo(dv)(a4)
	lw	a2, %lo(dv)(a4)
	lw	a3, %lo(dv+4)(a4)
	li	s2, -1
	addi	s0, a4, %lo(dv)
	call	__muldf3
	li	a2, 0
	li	a3, 0
	call	__adddf3
	lw	a4, 12(s0)
	lw	a5, 8(s0)
	lw	a2, 8(s0)
	lw	a3, 12(s0)
	mv	s3, a0
	mv	s1, a1
	mv	a0, a5
	mv	a1, a4
	call	__muldf3
	mv	a2, s3
	mv	a3, s1
	call	__adddf3
	lw	a4, 20(s0)
	lw	a5, 16(s0)
	lw	a2, 16(s0)
	lw	a3, 20(s0)
	mv	s3, a0
	mv	s1, a1
	mv	a0, a5
	mv	a1, a4
	call	__muldf3
	mv	a2, s3
	mv	a3, s1
	call	__adddf3
	lw	a4, 28(s0)
	lw	a5, 24(s0)
	lw	a2, 24(s0)
	lw	a3, 28(s0)
	mv	s3, a0
	mv	s1, a1
	mv	a0, a5
	mv	a1, a4
	call	__muldf3
	mv	a2, s3
	mv	a3, s1
	call	__adddf3
	lw	a4, 36(s0)
	lw	a5, 32(s0)
	lw	a2, 32(s0)
	lw	a3, 36(s0)
	mv	s0, a0
	mv	s1, a1
	mv	a0, a5
	mv	a1, a4
	call	__muldf3
	mv	a2, s0
	mv	a3, s1
	call	__adddf3
	li	s0, 0
	li	a1, 10
	sb	a1, 27(sp)
	li	t1, -23
	addi	a2, sp, 26
	lui	a4, 838861
	addi	a7, a4, -819
	addi	a6, a4, -820
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	srli	s1, a0, 1
	slli	a5, s0, 31
	or	a5, a5, s1
	srli	a4, s0, 1
	add	s1, a5, a4
	sltu	a3, s1, a5
	add	a3, a3, s1
	mulhu	s1, a3, a7
	srli	t0, s1, 2
	andi	s1, s1, -4
	add	t0, t0, s1
	sub	a3, a3, t0
	sub	s1, a5, a3
	mul	t0, s1, a6
	mulhu	a1, s1, a7
	add	a1, a1, t0
	sltu	a3, a5, a3
	sub	a4, a4, a3
	mul	a3, a4, a7
	seqz	a4, s0
	add	s0, a1, a3
	slli	a1, s1, 1
	sub	a1, a0, a1
	sltiu	a0, a0, 10
	mul	a3, s1, a7
	ori	a1, a1, 48
	sb	a1, 0(a2)
	and	a4, a4, a0
	addi	t1, t1, 1
	addi	a2, a2, -1
	mv	a0, a3
	beqz	a4, .LBB0_1
# %bb.2:
	addi	a2, t1, 24
	addi	a0, sp, 4
	sub	a1, a0, t1
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a1, %hi(fv)
	lw	a0, %lo(fv)(a1)
	addi	s1, a1, %lo(fv)
	lui	a1, 263168
	call	__divsf3
	li	a1, 0
	call	__addsf3
	lw	a2, 4(s1)
	mv	s0, a0
	lui	a1, 263168
	mv	a0, a2
	call	__divsf3
	mv	a1, a0
	mv	a0, s0
	call	__addsf3
	lw	a2, 8(s1)
	mv	s0, a0
	lui	a1, 263168
	mv	a0, a2
	call	__divsf3
	mv	a1, a0
	mv	a0, s0
	call	__addsf3
	lw	a2, 12(s1)
	mv	s0, a0
	lui	a1, 263168
	mv	a0, a2
	call	__divsf3
	mv	a1, a0
	mv	a0, s0
	call	__addsf3
	li	s0, 0
	li	a1, 10
	sb	a1, 27(sp)
	li	t1, -23
	addi	a2, sp, 26
	lui	a4, 838861
	addi	a7, a4, -819
	addi	a6, a4, -820
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	srli	s1, a0, 1
	slli	a5, s0, 31
	or	a5, a5, s1
	srli	a4, s0, 1
	add	s1, a5, a4
	sltu	a3, s1, a5
	add	a3, a3, s1
	mulhu	s1, a3, a7
	srli	t0, s1, 2
	andi	s1, s1, -4
	add	t0, t0, s1
	sub	a3, a3, t0
	sub	s1, a5, a3
	mul	t0, s1, a6
	mulhu	a1, s1, a7
	add	a1, a1, t0
	sltu	a3, a5, a3
	sub	a4, a4, a3
	mul	a3, a4, a7
	seqz	a4, s0
	add	s0, a1, a3
	slli	a1, s1, 1
	sub	a1, a0, a1
	sltiu	a0, a0, 10
	mul	a3, s1, a7
	ori	a1, a1, 48
	sb	a1, 0(a2)
	and	a4, a4, a0
	addi	t1, t1, 1
	addi	a2, a2, -1
	mv	a0, a3
	beqz	a4, .LBB0_3
# %bb.4:
	addi	a2, t1, 24
	addi	a0, sp, 4
	sub	a1, a0, t1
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
	li	s0, 0
	and	a4, a0, s2
	li	a0, 10
	sb	a0, 27(sp)
	li	t1, -23
	addi	a1, sp, 26
	lui	a3, 838861
	addi	a7, a3, -819
	addi	a6, a3, -820
.LBB0_5:                                # =>This Inner Loop Header: Depth=1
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
	beqz	a2, .LBB0_5
# %bb.6:
	addi	a2, t1, 24
	addi	a0, sp, 4
	sub	a1, a0, t1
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
	li	s0, 0
	and	a4, a0, s2
	li	a0, 10
	sb	a0, 27(sp)
	li	t1, -23
	addi	a1, sp, 26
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
	addi	a0, sp, 4
	sub	a1, a0, t1
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(fv+4)
	lw	a0, %lo(fv+4)(a0)
	call	sqrtf
	li	s0, 0
	li	a1, 10
	sb	a1, 27(sp)
	li	t1, -23
	addi	a2, sp, 26
	lui	a4, 838861
	addi	a7, a4, -819
	addi	a6, a4, -820
.LBB0_9:                                # =>This Inner Loop Header: Depth=1
	srli	s1, a0, 1
	slli	a5, s0, 31
	or	a5, a5, s1
	srli	a4, s0, 1
	add	s1, a5, a4
	sltu	a3, s1, a5
	add	a3, a3, s1
	mulhu	s1, a3, a7
	srli	t0, s1, 2
	andi	s1, s1, -4
	add	t0, t0, s1
	sub	a3, a3, t0
	sub	s1, a5, a3
	mul	t0, s1, a6
	mulhu	a1, s1, a7
	add	a1, a1, t0
	sltu	a3, a5, a3
	sub	a4, a4, a3
	mul	a3, a4, a7
	seqz	a4, s0
	add	s0, a1, a3
	slli	a1, s1, 1
	sub	a1, a0, a1
	sltiu	a0, a0, 10
	mul	a3, s1, a7
	ori	a1, a1, 48
	sb	a1, 0(a2)
	and	a4, a4, a0
	addi	t1, t1, 1
	addi	a2, a2, -1
	mv	a0, a3
	beqz	a4, .LBB0_9
# %bb.10:
	addi	a2, t1, 24
	addi	a0, sp, 4
	sub	a1, a0, t1
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(dv)
	addi	a0, a0, %lo(dv)
	lw	zero, 12(a0)
	lw	a0, 8(a0)
	li	s0, 0
	and	a4, a0, s2
	li	a0, 10
	sb	a0, 27(sp)
	li	t1, -23
	addi	a1, sp, 26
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
	addi	a0, sp, 4
	sub	a1, a0, t1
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
	li	s0, 0
	and	a4, a0, s2
	li	a0, 10
	sb	a0, 27(sp)
	li	t1, -23
	addi	a1, sp, 26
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
	addi	a0, sp, 4
	sub	a1, a0, t1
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
	li	s0, 0
	and	a4, a0, s2
	li	a0, 10
	sb	a0, 27(sp)
	li	t1, -23
	addi	a1, sp, 26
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
	addi	a0, sp, 4
	sub	a1, a0, t1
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
	li	s0, 0
	li	a1, 10
	sb	a1, 27(sp)
	li	t1, -23
	addi	a2, sp, 26
	lui	a4, 838861
	addi	a7, a4, -819
	addi	a6, a4, -820
.LBB0_17:                               # =>This Inner Loop Header: Depth=1
	srli	s1, a0, 1
	slli	a5, s0, 31
	or	a5, a5, s1
	srli	a4, s0, 1
	add	s1, a5, a4
	sltu	a3, s1, a5
	add	a3, a3, s1
	mulhu	s1, a3, a7
	srli	t0, s1, 2
	andi	s1, s1, -4
	add	t0, t0, s1
	sub	a3, a3, t0
	sub	s1, a5, a3
	mul	t0, s1, a6
	mulhu	a1, s1, a7
	add	a1, a1, t0
	sltu	a3, a5, a3
	sub	a4, a4, a3
	mul	a3, a4, a7
	seqz	a4, s0
	add	s0, a1, a3
	slli	a1, s1, 1
	sub	a1, a0, a1
	sltiu	a0, a0, 10
	mul	a3, s1, a7
	ori	a1, a1, 48
	sb	a1, 0(a2)
	and	a4, a4, a0
	addi	t1, t1, 1
	addi	a2, a2, -1
	mv	a0, a3
	beqz	a4, .LBB0_17
# %bb.18:
	addi	a2, t1, 24
	addi	a0, sp, 4
	sub	a1, a0, t1
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(fv+8)
	lw	a0, %lo(fv+8)(a0)
	call	__fixsfsi
	li	s0, 0
	li	a1, 10
	sb	a1, 27(sp)
	li	t1, -23
	addi	a2, sp, 26
	lui	a4, 838861
	addi	a7, a4, -819
	addi	a6, a4, -820
.LBB0_19:                               # =>This Inner Loop Header: Depth=1
	srli	s1, a0, 1
	slli	a5, s0, 31
	or	a5, a5, s1
	srli	a4, s0, 1
	add	s1, a5, a4
	sltu	a3, s1, a5
	add	a3, a3, s1
	mulhu	s1, a3, a7
	srli	t0, s1, 2
	andi	s1, s1, -4
	add	t0, t0, s1
	sub	a3, a3, t0
	sub	s1, a5, a3
	mul	t0, s1, a6
	mulhu	a1, s1, a7
	add	a1, a1, t0
	sltu	a3, a5, a3
	sub	a4, a4, a3
	mul	a3, a4, a7
	seqz	a4, s0
	add	s0, a1, a3
	slli	a1, s1, 1
	sub	a1, a0, a1
	sltiu	a0, a0, 10
	mul	a3, s1, a7
	ori	a1, a1, 48
	sb	a1, 0(a2)
	and	a4, a4, a0
	addi	t1, t1, 1
	addi	a2, a2, -1
	mv	a0, a3
	beqz	a4, .LBB0_19
# %bb.20:
	addi	a2, t1, 24
	addi	a0, sp, 4
	sub	a1, a0, t1
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(fv+4)
	lw	a0, %lo(fv+4)(a0)
	call	__fixsfsi
	li	s0, 0
	li	a1, 10
	sb	a1, 27(sp)
	li	t1, -23
	addi	a2, sp, 26
	lui	a4, 838861
	addi	a7, a4, -819
	addi	a6, a4, -820
.LBB0_21:                               # =>This Inner Loop Header: Depth=1
	srli	s1, a0, 1
	slli	a5, s0, 31
	or	a5, a5, s1
	srli	a4, s0, 1
	add	s1, a5, a4
	sltu	a3, s1, a5
	add	a3, a3, s1
	mulhu	s1, a3, a7
	srli	t0, s1, 2
	andi	s1, s1, -4
	add	t0, t0, s1
	sub	a3, a3, t0
	sub	s1, a5, a3
	mul	t0, s1, a6
	mulhu	a1, s1, a7
	add	a1, a1, t0
	sltu	a3, a5, a3
	sub	a4, a4, a3
	mul	a3, a4, a7
	seqz	a4, s0
	add	s0, a1, a3
	slli	a1, s1, 1
	sub	a1, a0, a1
	sltiu	a0, a0, 10
	mul	a3, s1, a7
	ori	a1, a1, 48
	sb	a1, 0(a2)
	and	a4, a4, a0
	addi	t1, t1, 1
	addi	a2, a2, -1
	mv	a0, a3
	beqz	a4, .LBB0_21
# %bb.22:
	addi	a2, t1, 24
	addi	a0, sp, 4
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
	li	s0, 0
	and	a4, a0, s2
	li	a0, 10
	sb	a0, 27(sp)
	li	t1, -23
	addi	a1, sp, 26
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
	addi	a0, sp, 4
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
	li	a1, 10
	sb	a1, 27(sp)
	li	t1, -23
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
	srli	t0, s1, 2
	andi	s1, s1, -4
	add	t0, t0, s1
	sub	a3, a3, t0
	sub	s1, a5, a3
	mul	t0, s1, a6
	mulhu	a1, s1, a7
	add	a1, a1, t0
	sltu	a3, a5, a3
	sub	a4, a4, a3
	mul	a3, a4, a7
	seqz	a4, s0
	add	s0, a1, a3
	slli	a1, s1, 1
	sub	a1, a0, a1
	sltiu	a0, a0, 10
	mul	a3, s1, a7
	ori	a1, a1, 48
	sb	a1, 0(a2)
	and	a4, a4, a0
	addi	t1, t1, 1
	addi	a2, a2, -1
	mv	a0, a3
	beqz	a4, .LBB0_25
# %bb.26:
	addi	a2, t1, 24
	addi	a0, sp, 4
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
	li	s0, 0
	and	a4, a0, s2
	li	a0, 10
	sb	a0, 27(sp)
	li	t1, -23
	addi	a1, sp, 26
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
	addi	a0, sp, 4
	sub	a1, a0, t1
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(fv)
	lw	a0, %lo(fv)(a0)
	call	__extendsfdf2
	li	s0, 0
	and	a4, a0, s2
	li	a0, 10
	sb	a0, 27(sp)
	li	t1, -23
	addi	a1, sp, 26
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
	addi	a0, sp, 4
	sub	a1, a0, t1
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
	li	s0, 0
	li	a1, 10
	sb	a1, 27(sp)
	li	t1, -23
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
	srli	t0, s1, 2
	andi	s1, s1, -4
	add	t0, t0, s1
	sub	a3, a3, t0
	sub	s1, a5, a3
	mul	t0, s1, a6
	mulhu	a1, s1, a7
	add	a1, a1, t0
	sltu	a3, a5, a3
	sub	a4, a4, a3
	mul	a3, a4, a7
	seqz	a4, s0
	add	s0, a1, a3
	slli	a1, s1, 1
	sub	a1, a0, a1
	sltiu	a0, a0, 10
	mul	a3, s1, a7
	ori	a1, a1, 48
	sb	a1, 0(a2)
	and	a4, a4, a0
	addi	t1, t1, 1
	addi	a2, a2, -1
	mv	a0, a3
	beqz	a4, .LBB0_31
# %bb.32:
	addi	a2, t1, 24
	addi	a0, sp, 4
	sub	a1, a0, t1
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(dv)
	lw	zero, %lo(dv+4)(a0)
	lw	zero, %lo(dv)(a0)
	addi	a2, a0, %lo(dv)
	lw	zero, 36(a2)
	lw	zero, 32(a2)
	lw	zero, %lo(dv+4)(a0)
	lw	zero, %lo(dv)(a0)
	lw	zero, 36(a2)
	lw	zero, 32(a2)
	lw	zero, %lo(dv+4)(a0)
	lw	zero, %lo(dv)(a0)
	lw	zero, 36(a2)
	lw	zero, 32(a2)
	lw	zero, %lo(dv+4)(a0)
	lw	zero, %lo(dv)(a0)
	lw	zero, 36(a2)
	lw	zero, 32(a2)
	lw	zero, %lo(dv+4)(a0)
	lw	zero, %lo(dv)(a0)
	lw	zero, 36(a2)
	lw	zero, 32(a2)
	lw	zero, %lo(dv+4)(a0)
	lw	zero, %lo(dv)(a0)
	lw	zero, 36(a2)
	lw	zero, 32(a2)
	lw	zero, %lo(dv+4)(a0)
	lw	zero, %lo(dv)(a0)
	lw	zero, 36(a2)
	lw	zero, 32(a2)
	lw	a1, %lo(dv+4)(a0)
	lw	a0, %lo(dv)(a0)
	lw	s0, 32(a2)
	lw	s1, 36(a2)
	lui	a3, 262592
	li	a2, 0
	call	__muldf3
	mv	a2, s0
	mv	a3, s1
	call	__adddf3
	li	s1, 0
	and	a3, a0, s2
	li	a0, 10
	sb	a0, 27(sp)
	li	t1, -23
	addi	a1, sp, 26
	lui	a6, 838861
.LBB0_33:                               # =>This Inner Loop Header: Depth=1
	srli	a5, a3, 1
	slli	a4, s1, 31
	or	a4, a4, a5
	srli	a7, s1, 1
	add	a5, a4, a7
	sltu	a2, a5, a4
	add	a2, a2, a5
	addi	a5, a6, -819
	mulhu	s0, a2, a5
	srli	t0, s0, 2
	andi	s0, s0, -4
	add	t0, t0, s0
	sub	a2, a2, t0
	sub	s0, a4, a2
	addi	a0, a6, -820
	mul	t0, s0, a0
	mulhu	a0, s0, a5
	add	a0, a0, t0
	sltu	a2, a4, a2
	sub	a2, a7, a2
	mul	a2, a2, a5
	seqz	a4, s1
	add	s1, a0, a2
	slli	a0, s0, 1
	sub	a0, a3, a0
	sltiu	a2, a3, 10
	mul	a3, s0, a5
	ori	a0, a0, 48
	sb	a0, 0(a1)
	and	a2, a2, a4
	addi	t1, t1, 1
	addi	a1, a1, -1
	beqz	a2, .LBB0_33
# %bb.34:
	addi	a2, t1, 24
	addi	a0, sp, 4
	sub	a1, a0, t1
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a2, %hi(dv)
	lw	a0, %lo(dv)(a2)
	lw	a1, %lo(dv+4)(a2)
	addi	s0, a2, %lo(dv)
	lui	a3, 261888
	li	a2, 0
	call	__gtdf2
	lw	a2, 8(s0)
	lw	a1, 12(s0)
	sgtz	s1, a0
	lui	a3, 261888
	mv	a0, a2
	li	a2, 0
	call	__gtdf2
	lw	a2, 16(s0)
	lw	a1, 20(s0)
	sgtz	a0, a0
	add	s2, s1, a0
	lui	a3, 261888
	mv	a0, a2
	li	a2, 0
	call	__gtdf2
	lw	a2, 24(s0)
	lw	a1, 28(s0)
	sgtz	s1, a0
	lui	a3, 261888
	mv	a0, a2
	li	a2, 0
	call	__gtdf2
	lw	a2, 32(s0)
	lw	a1, 36(s0)
	sgtz	a0, a0
	add	a0, a0, s1
	add	s2, s2, a0
	lui	a3, 261888
	mv	a0, a2
	li	a2, 0
	call	__gtdf2
	lw	a2, 40(s0)
	lw	a1, 44(s0)
	sgtz	s1, a0
	lui	a3, 261888
	mv	a0, a2
	li	a2, 0
	call	__gtdf2
	lw	a1, 44(s0)
	lw	a4, 40(s0)
	lw	a2, 40(s0)
	lw	a3, 44(s0)
	sgtz	a0, a0
	add	s3, s1, a0
	mv	a0, a4
	call	__divdf3
	mv	s0, a0
	mv	s1, a1
	mv	a2, a0
	mv	a3, a1
	call	__unorddf2
	snez	a0, a0
	add	a0, a0, s3
	add	s2, s2, a0
	mv	a0, s0
	mv	a1, s1
	mv	a2, s0
	mv	a3, s1
	call	__unorddf2
	snez	a0, a0
	addi	a0, a0, -1
	andi	a0, a0, 10
	add	a0, a0, s2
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

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym dv
	.addrsig_sym fv
	.addrsig_sym iv
