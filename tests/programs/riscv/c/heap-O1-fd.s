	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"heap.c"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -112
	sw	ra, 108(sp)                     # 4-byte Folded Spill
	sw	s0, 104(sp)                     # 4-byte Folded Spill
	sw	s1, 100(sp)                     # 4-byte Folded Spill
	sw	s2, 96(sp)                      # 4-byte Folded Spill
	sw	s3, 92(sp)                      # 4-byte Folded Spill
	sw	s4, 88(sp)                      # 4-byte Folded Spill
	sw	s5, 84(sp)                      # 4-byte Folded Spill
	sw	s6, 80(sp)                      # 4-byte Folded Spill
	sw	s7, 76(sp)                      # 4-byte Folded Spill
	sw	s8, 72(sp)                      # 4-byte Folded Spill
	sw	s9, 68(sp)                      # 4-byte Folded Spill
	sw	s10, 64(sp)                     # 4-byte Folded Spill
	sw	s11, 60(sp)                     # 4-byte Folded Spill
	lui	s2, 1
	addi	s2, s2, -1
	li	a0, 222
	lui	a2, 3
	li	a3, 3
	li	a4, 34
	li	a5, -1
	li	a1, 0
	call	sys6
	mv	s3, a0
	li	s0, 0
	and	a4, a0, s2
	li	a0, 10
	sb	a0, 27(sp)
	li	t1, -23
	addi	a1, sp, 26
	lui	a3, 838861
	addi	a7, a3, -819
	addi	a6, a3, -820
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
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
	beqz	a2, .LBB0_1
# %bb.2:
	addi	a2, t1, 24
	addi	a0, sp, 4
	sub	a1, a0, t1
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 0
	lui	a1, 3
	add	a1, a1, s3
	mv	a2, s3
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	lbu	a3, 0(a2)
	slli	a4, a0, 5
	sub	a0, a4, a0
	addi	a2, a2, 1
	add	a0, a0, a3
	bne	a2, a1, .LBB0_3
# %bb.4:
	li	s0, 0
	li	a1, 10
	sb	a1, 27(sp)
	li	t1, -23
	addi	a2, sp, 26
	lui	a4, 838861
	addi	a7, a4, -819
	addi	a6, a4, -820
.LBB0_5:                                # =>This Inner Loop Header: Depth=1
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
	beqz	a4, .LBB0_5
# %bb.6:
	addi	a2, t1, 24
	addi	a0, sp, 4
	sub	a1, a0, t1
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 0
	lui	a1, 3
.LBB0_7:                                # =>This Inner Loop Header: Depth=1
	slli	a2, a0, 3
	sub	a2, a2, a0
	addi	a2, a2, 1
	add	a3, s3, a0
	addi	a0, a0, 1
	sb	a2, 0(a3)
	bne	a0, a1, .LBB0_7
# %bb.8:
	lui	a0, 1
	add	a0, a0, s3
	li	a1, 1
	li	a7, 215
	li	a2, 0
	#APP
	ecall
	#NO_APP
	srai	s0, a0, 31
	li	a1, 10
	sb	a1, 27(sp)
	li	t0, -23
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
	beqz	a4, .LBB0_9
# %bb.10:
	addi	a2, t0, 24
	addi	a0, sp, 4
	sub	a1, a0, t0
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	s1, 1
	add	s4, s3, s1
	li	a0, 222
	lui	a2, 1
	li	a3, 3
	li	a4, 50
	li	a5, -1
	mv	a1, s4
	call	sys6
	sub	s0, a0, s3
	srai	a4, s0, 31
	li	a0, 10
	sb	a0, 27(sp)
	li	t0, -23
	addi	a1, sp, 26
	lui	a3, 838861
	addi	a7, a3, -819
	addi	a6, a3, -820
.LBB0_11:                               # =>This Inner Loop Header: Depth=1
	srli	s1, s0, 1
	slli	a5, a4, 31
	or	a5, a5, s1
	srli	a3, a4, 1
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
	seqz	a3, a4
	add	a4, t1, a2
	slli	a2, a0, 1
	sub	a2, s0, a2
	sltiu	a5, s0, 10
	mul	s0, a0, a7
	ori	a0, a2, 48
	sb	a0, 0(a1)
	and	a3, a3, a5
	addi	t0, t0, 1
	addi	a1, a1, -1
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
	li	a0, 0
	lui	a1, 3
	add	a1, a1, s3
	mv	a2, s3
.LBB0_13:                               # =>This Inner Loop Header: Depth=1
	lbu	a3, 0(a2)
	slli	a4, a0, 5
	sub	a0, a4, a0
	addi	a2, a2, 1
	add	a0, a0, a3
	bne	a2, a1, .LBB0_13
# %bb.14:
	li	s0, 0
	li	a1, 10
	sb	a1, 27(sp)
	li	t1, -23
	addi	a2, sp, 26
	lui	a4, 838861
	addi	a7, a4, -819
	addi	a6, a4, -820
.LBB0_15:                               # =>This Inner Loop Header: Depth=1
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
	beqz	a4, .LBB0_15
# %bb.16:
	addi	a2, t1, 24
	addi	a0, sp, 4
	sub	a1, a0, t1
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, 256
	addi	a4, a0, 34
	li	a0, 222
	lui	a2, 1
	li	a3, 3
	li	a5, -1
	mv	a1, s4
	call	sys6
	neg	s1, a0
	srai	a4, s1, 31
	li	a0, 10
	sb	a0, 27(sp)
	li	t0, -23
	addi	a1, sp, 26
	lui	a3, 838861
	addi	a7, a3, -819
	addi	a6, a3, -820
.LBB0_17:                               # =>This Inner Loop Header: Depth=1
	srli	s0, s1, 1
	slli	a5, a4, 31
	or	a5, a5, s0
	srli	a3, a4, 1
	add	s0, a5, a3
	sltu	a2, s0, a5
	add	a2, a2, s0
	mulhu	s0, a2, a7
	srli	a0, s0, 2
	andi	s0, s0, -4
	add	a0, a0, s0
	sub	a2, a2, a0
	sub	a0, a5, a2
	mul	t1, a0, a6
	mulhu	s0, a0, a7
	add	t1, t1, s0
	sltu	a2, a5, a2
	sub	a3, a3, a2
	mul	a2, a3, a7
	seqz	a3, a4
	add	a4, t1, a2
	slli	a2, a0, 1
	sub	a2, s1, a2
	sltiu	a5, s1, 10
	mul	s1, a0, a7
	ori	a0, a2, 48
	sb	a0, 0(a1)
	and	a3, a3, a5
	addi	t0, t0, 1
	addi	a1, a1, -1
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
	addi	s4, s3, 1
	li	a0, 222
	lui	a2, 1
	li	a3, 3
	li	a4, 50
	li	a5, -1
	mv	a1, s4
	call	sys6
	neg	s0, a0
	srai	a4, s0, 31
	li	a0, 10
	sb	a0, 27(sp)
	li	t0, -23
	addi	a1, sp, 26
	lui	a3, 838861
	addi	a7, a3, -819
	addi	a6, a3, -820
.LBB0_19:                               # =>This Inner Loop Header: Depth=1
	srli	s1, s0, 1
	slli	a5, a4, 31
	or	a5, a5, s1
	srli	a3, a4, 1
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
	seqz	a3, a4
	add	a4, t1, a2
	slli	a2, a0, 1
	sub	a2, s0, a2
	sltiu	a5, s0, 10
	mul	s0, a0, a7
	ori	a0, a2, 48
	sb	a0, 0(a1)
	and	a3, a3, a5
	addi	t0, t0, 1
	addi	a1, a1, -1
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
	li	a0, 222
	li	a3, 3
	li	a4, 34
	li	a5, -1
	li	a1, 0
	li	a2, 0
	call	sys6
	neg	s1, a0
	srai	a4, s1, 31
	li	a0, 10
	sb	a0, 27(sp)
	li	t0, -23
	addi	a1, sp, 26
	lui	a3, 838861
	addi	a7, a3, -819
	addi	a6, a3, -820
.LBB0_21:                               # =>This Inner Loop Header: Depth=1
	srli	s0, s1, 1
	slli	a5, a4, 31
	or	a5, a5, s0
	srli	a3, a4, 1
	add	s0, a5, a3
	sltu	a2, s0, a5
	add	a2, a2, s0
	mulhu	s0, a2, a7
	srli	a0, s0, 2
	andi	s0, s0, -4
	add	a0, a0, s0
	sub	a2, a2, a0
	sub	a0, a5, a2
	mul	t1, a0, a6
	mulhu	s0, a0, a7
	add	t1, t1, s0
	sltu	a2, a5, a2
	sub	a3, a3, a2
	mul	a2, a3, a7
	seqz	a3, a4
	add	a4, t1, a2
	slli	a2, a0, 1
	sub	a2, s1, a2
	sltiu	a5, s1, 10
	mul	s1, a0, a7
	ori	a0, a2, 48
	sb	a0, 0(a1)
	and	a3, a3, a5
	addi	t0, t0, 1
	addi	a1, a1, -1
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
	li	a0, 222
	lui	a2, 1
	li	a3, 3
	li	a4, 32
	li	a5, -1
	li	a1, 0
	call	sys6
	neg	s1, a0
	srai	a4, s1, 31
	li	a0, 10
	sb	a0, 27(sp)
	li	t0, -23
	addi	a1, sp, 26
	lui	a3, 838861
	addi	a7, a3, -819
	addi	a6, a3, -820
.LBB0_23:                               # =>This Inner Loop Header: Depth=1
	srli	s0, s1, 1
	slli	a5, a4, 31
	or	a5, a5, s0
	srli	a3, a4, 1
	add	s0, a5, a3
	sltu	a2, s0, a5
	add	a2, a2, s0
	mulhu	s0, a2, a7
	srli	a0, s0, 2
	andi	s0, s0, -4
	add	a0, a0, s0
	sub	a2, a2, a0
	sub	a0, a5, a2
	mul	t1, a0, a6
	mulhu	s0, a0, a7
	add	t1, t1, s0
	sltu	a2, a5, a2
	sub	a3, a3, a2
	mul	a2, a3, a7
	seqz	a3, a4
	add	a4, t1, a2
	slli	a2, a0, 1
	sub	a2, s1, a2
	sltiu	a5, s1, 10
	mul	s1, a0, a7
	ori	a0, a2, 48
	sb	a0, 0(a1)
	and	a3, a3, a5
	addi	t0, t0, 1
	addi	a1, a1, -1
	beqz	a3, .LBB0_23
# %bb.24:
	addi	a2, t0, 24
	addi	a0, sp, 4
	sub	a1, a0, t0
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 222
	lui	a2, 1
	li	a3, 3
	li	a4, 2
	li	a5, -1
	li	a1, 0
	call	sys6
	neg	s1, a0
	srai	a4, s1, 31
	li	a0, 10
	sb	a0, 27(sp)
	li	t0, -23
	addi	a1, sp, 26
	lui	a3, 838861
	addi	a7, a3, -819
	addi	a6, a3, -820
.LBB0_25:                               # =>This Inner Loop Header: Depth=1
	srli	s0, s1, 1
	slli	a5, a4, 31
	or	a5, a5, s0
	srli	a3, a4, 1
	add	s0, a5, a3
	sltu	a2, s0, a5
	add	a2, a2, s0
	mulhu	s0, a2, a7
	srli	a0, s0, 2
	andi	s0, s0, -4
	add	a0, a0, s0
	sub	a2, a2, a0
	sub	a0, a5, a2
	mul	t1, a0, a6
	mulhu	s0, a0, a7
	add	t1, t1, s0
	sltu	a2, a5, a2
	sub	a3, a3, a2
	mul	a2, a3, a7
	seqz	a3, a4
	add	a4, t1, a2
	slli	a2, a0, 1
	sub	a2, s1, a2
	sltiu	a5, s1, 10
	mul	s1, a0, a7
	ori	a0, a2, 48
	sb	a0, 0(a1)
	and	a3, a3, a5
	addi	t0, t0, 1
	addi	a1, a1, -1
	beqz	a3, .LBB0_25
# %bb.26:
	addi	a2, t0, 24
	addi	a0, sp, 4
	sub	a1, a0, t0
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a1, 1
	li	a7, 215
	li	a2, 0
	mv	a0, s4
	#APP
	ecall
	#NO_APP
	neg	s1, a0
	srai	a4, s1, 31
	li	a0, 10
	sb	a0, 27(sp)
	li	t0, -23
	addi	a1, sp, 26
	lui	a3, 838861
	addi	a7, a3, -819
	addi	a6, a3, -820
.LBB0_27:                               # =>This Inner Loop Header: Depth=1
	srli	s0, s1, 1
	slli	a5, a4, 31
	or	a5, a5, s0
	srli	a3, a4, 1
	add	s0, a5, a3
	sltu	a2, s0, a5
	add	a2, a2, s0
	mulhu	s0, a2, a7
	srli	a0, s0, 2
	andi	s0, s0, -4
	add	a0, a0, s0
	sub	a2, a2, a0
	sub	a0, a5, a2
	mul	t1, a0, a6
	mulhu	s0, a0, a7
	add	t1, t1, s0
	sltu	a2, a5, a2
	sub	a3, a3, a2
	mul	a2, a3, a7
	seqz	a3, a4
	add	a4, t1, a2
	slli	a2, a0, 1
	sub	a2, s1, a2
	sltiu	a5, s1, 10
	mul	s1, a0, a7
	ori	a0, a2, 48
	sb	a0, 0(a1)
	and	a3, a3, a5
	addi	t0, t0, 1
	addi	a1, a1, -1
	beqz	a3, .LBB0_27
# %bb.28:
	addi	a2, t0, 24
	addi	a0, sp, 4
	sub	a1, a0, t0
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a7, 215
	li	a1, 0
	li	a2, 0
	mv	a0, s3
	#APP
	ecall
	#NO_APP
	neg	s1, a0
	srai	a4, s1, 31
	li	a0, 10
	sb	a0, 27(sp)
	li	t0, -23
	addi	a1, sp, 26
	lui	a3, 838861
	addi	a7, a3, -819
	addi	a6, a3, -820
.LBB0_29:                               # =>This Inner Loop Header: Depth=1
	srli	s0, s1, 1
	slli	a5, a4, 31
	or	a5, a5, s0
	srli	a3, a4, 1
	add	s0, a5, a3
	sltu	a2, s0, a5
	add	a2, a2, s0
	mulhu	s0, a2, a7
	srli	a0, s0, 2
	andi	s0, s0, -4
	add	a0, a0, s0
	sub	a2, a2, a0
	sub	a0, a5, a2
	mul	t1, a0, a6
	mulhu	s0, a0, a7
	add	t1, t1, s0
	sltu	a2, a5, a2
	sub	a3, a3, a2
	mul	a2, a3, a7
	seqz	a3, a4
	add	a4, t1, a2
	slli	a2, a0, 1
	sub	a2, s1, a2
	sltiu	a5, s1, 10
	mul	s1, a0, a7
	ori	a0, a2, 48
	sb	a0, 0(a1)
	and	a3, a3, a5
	addi	t0, t0, 1
	addi	a1, a1, -1
	beqz	a3, .LBB0_29
# %bb.30:
	addi	a2, t0, 24
	addi	a0, sp, 4
	sub	a1, a0, t0
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a1, 1
	li	a2, 1
	li	a7, 226
	mv	a0, s3
	#APP
	ecall
	#NO_APP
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
	lui	a1, 1
	li	a2, 3
	li	a7, 226
	mv	a0, s3
	#APP
	ecall
	#NO_APP
	srai	s0, a0, 31
	li	a1, 10
	sb	a1, 27(sp)
	li	t0, -23
	addi	a2, sp, 26
	lui	a4, 838861
	addi	a7, a4, -819
	addi	a6, a4, -820
.LBB0_33:                               # =>This Inner Loop Header: Depth=1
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
	beqz	a4, .LBB0_33
# %bb.34:
	li	t1, 0
	addi	a2, t0, 24
	addi	a0, sp, 4
	sub	a1, a0, t0
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a7, 214
	li	a1, 0
	li	a2, 0
	li	a0, 0
	#APP
	ecall
	#NO_APP
	mv	a6, a0
	and	s1, a0, s2
	li	a0, 10
	sb	a0, 27(sp)
	li	a0, -23
	addi	a1, sp, 26
	lui	a3, 838861
	addi	t0, a3, -819
	addi	a7, a3, -820
.LBB0_35:                               # =>This Inner Loop Header: Depth=1
	srli	s0, s1, 1
	slli	a4, t1, 31
	or	a4, a4, s0
	srli	a5, t1, 1
	add	a3, a4, a5
	sltu	s0, a3, a4
	add	a3, a3, s0
	mulhu	s0, a3, t0
	srli	a2, s0, 2
	andi	s0, s0, -4
	add	a2, a2, s0
	sub	a3, a3, a2
	sub	a2, a4, a3
	mul	t2, a2, a7
	mulhu	s0, a2, t0
	add	t2, t2, s0
	sltu	a3, a4, a3
	sub	a5, a5, a3
	mul	a3, a5, t0
	seqz	a4, t1
	add	t1, t2, a3
	slli	a3, a2, 1
	sub	a3, s1, a3
	sltiu	a5, s1, 10
	mul	s1, a2, t0
	ori	a2, a3, 48
	sb	a2, 0(a1)
	and	a4, a4, a5
	addi	a0, a0, 1
	addi	a1, a1, -1
	beqz	a4, .LBB0_35
# %bb.36:
	addi	a2, a0, 24
	addi	a1, sp, 4
	sub	a1, a1, a0
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, 2
	addi	a0, a0, 1808
	add	a0, a0, a6
	li	a7, 214
	li	a1, 0
	li	a2, 0
	#APP
	ecall
	#NO_APP
	sub	a3, a0, a6
	srai	a0, a3, 31
	li	a1, 10
	sb	a1, 27(sp)
	li	t1, -23
	addi	a1, sp, 26
	lui	a4, 838861
	addi	t0, a4, -819
	addi	a7, a4, -820
.LBB0_37:                               # =>This Inner Loop Header: Depth=1
	srli	s0, a3, 1
	slli	a5, a0, 31
	or	a5, a5, s0
	srli	a4, a0, 1
	add	s0, a5, a4
	sltu	a2, s0, a5
	add	a2, a2, s0
	mulhu	s0, a2, t0
	srli	s1, s0, 2
	andi	s0, s0, -4
	add	s0, s0, s1
	sub	a2, a2, s0
	sub	s1, a5, a2
	mul	t2, s1, a7
	mulhu	s0, s1, t0
	add	t2, t2, s0
	sltu	a2, a5, a2
	sub	a4, a4, a2
	mul	a2, a4, t0
	seqz	a0, a0
	add	a2, a2, t2
	slli	a4, s1, 1
	sub	a4, a3, a4
	sltiu	a3, a3, 10
	mul	a5, s1, t0
	ori	a4, a4, 48
	sb	a4, 0(a1)
	and	a4, a0, a3
	addi	t1, t1, 1
	addi	a1, a1, -1
	mv	a3, a5
	mv	a0, a2
	beqz	a4, .LBB0_37
# %bb.38:
	li	a4, 0
	addi	a2, t1, 24
	addi	a0, sp, 4
	sub	a1, a0, t1
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, 2
	addi	a0, a0, 1808
	add	a0, a0, a6
	mv	a1, a6
.LBB0_39:                               # =>This Inner Loop Header: Depth=1
	lbu	a2, 0(a1)
	slli	a3, a4, 5
	sub	a3, a3, a4
	addi	a1, a1, 1
	add	a4, a3, a2
	bne	a1, a0, .LBB0_39
# %bb.40:
	li	s0, 0
	li	a0, 10
	sb	a0, 27(sp)
	li	t2, -23
	addi	a1, sp, 26
	lui	a3, 838861
	addi	t0, a3, -819
	addi	a7, a3, -820
.LBB0_41:                               # =>This Inner Loop Header: Depth=1
	srli	a3, a4, 1
	slli	s1, s0, 31
	or	a3, a3, s1
	srli	a5, s0, 1
	add	s1, a3, a5
	sltu	a2, s1, a3
	add	a2, a2, s1
	mulhu	s1, a2, t0
	srli	t1, s1, 2
	andi	s1, s1, -4
	add	t1, t1, s1
	sub	a2, a2, t1
	sub	s1, a3, a2
	mul	t1, s1, a7
	mulhu	a0, s1, t0
	add	a0, a0, t1
	sltu	a2, a3, a2
	sub	a5, a5, a2
	mul	a2, a5, t0
	seqz	a3, s0
	add	s0, a0, a2
	slli	a0, s1, 1
	sub	a0, a4, a0
	sltiu	a2, a4, 10
	mul	a4, s1, t0
	ori	a0, a0, 48
	sb	a0, 0(a1)
	and	a2, a2, a3
	addi	t2, t2, 1
	addi	a1, a1, -1
	beqz	a2, .LBB0_41
# %bb.42:
	addi	a2, t2, 24
	addi	a0, sp, 4
	sub	a1, a0, t2
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 0
	lui	a1, 2
	addi	a1, a1, 1808
.LBB0_43:                               # =>This Inner Loop Header: Depth=1
	slli	a2, a0, 3
	sub	a2, a2, a0
	addi	a2, a2, 3
	add	a3, a6, a0
	addi	a0, a0, 1
	sb	a2, 0(a3)
	bne	a0, a1, .LBB0_43
# %bb.44:
	li	a0, 0
	lui	a1, 2
	addi	a1, a1, 1808
	add	a1, a1, a6
	mv	a2, a6
.LBB0_45:                               # =>This Inner Loop Header: Depth=1
	lbu	a3, 0(a2)
	slli	a4, a0, 5
	sub	a0, a4, a0
	addi	a2, a2, 1
	add	a0, a0, a3
	bne	a2, a1, .LBB0_45
# %bb.46:
	li	s0, 0
	li	a1, 10
	sb	a1, 27(sp)
	li	t2, -23
	addi	a2, sp, 26
	lui	a3, 838861
	addi	t0, a3, -819
	addi	a7, a3, -820
.LBB0_47:                               # =>This Inner Loop Header: Depth=1
	srli	a3, a0, 1
	slli	s1, s0, 31
	or	a3, a3, s1
	srli	a5, s0, 1
	add	s1, a3, a5
	sltu	a4, s1, a3
	add	a4, a4, s1
	mulhu	s1, a4, t0
	srli	t1, s1, 2
	andi	s1, s1, -4
	add	t1, t1, s1
	sub	a4, a4, t1
	sub	s1, a3, a4
	mul	t1, s1, a7
	mulhu	a1, s1, t0
	add	a1, a1, t1
	sltu	a3, a3, a4
	sub	a5, a5, a3
	mul	a3, a5, t0
	seqz	a4, s0
	add	s0, a1, a3
	slli	a1, s1, 1
	sub	a1, a0, a1
	sltiu	a0, a0, 10
	mul	a3, s1, t0
	ori	a1, a1, 48
	sb	a1, 0(a2)
	and	a4, a4, a0
	addi	t2, t2, 1
	addi	a2, a2, -1
	mv	a0, a3
	beqz	a4, .LBB0_47
# %bb.48:
	addi	a2, t2, 24
	addi	a0, sp, 4
	sub	a1, a0, t2
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, 1
	addi	a0, a0, 904
	add	a0, a0, a6
	li	a7, 214
	li	a1, 0
	li	a2, 0
	#APP
	ecall
	#NO_APP
	sub	a3, a0, a6
	srai	a0, a3, 31
	li	a1, 10
	sb	a1, 27(sp)
	li	t1, -23
	addi	a1, sp, 26
	lui	a4, 838861
	addi	t0, a4, -819
	addi	a7, a4, -820
.LBB0_49:                               # =>This Inner Loop Header: Depth=1
	srli	s0, a3, 1
	slli	a5, a0, 31
	or	a5, a5, s0
	srli	a4, a0, 1
	add	s0, a5, a4
	sltu	a2, s0, a5
	add	a2, a2, s0
	mulhu	s0, a2, t0
	srli	s1, s0, 2
	andi	s0, s0, -4
	add	s0, s0, s1
	sub	a2, a2, s0
	sub	s1, a5, a2
	mul	t2, s1, a7
	mulhu	s0, s1, t0
	add	t2, t2, s0
	sltu	a2, a5, a2
	sub	a4, a4, a2
	mul	a2, a4, t0
	seqz	a0, a0
	add	a2, a2, t2
	slli	a4, s1, 1
	sub	a4, a3, a4
	sltiu	a3, a3, 10
	mul	a5, s1, t0
	ori	a4, a4, 48
	sb	a4, 0(a1)
	and	a4, a0, a3
	addi	t1, t1, 1
	addi	a1, a1, -1
	mv	a3, a5
	mv	a0, a2
	beqz	a4, .LBB0_49
# %bb.50:
	addi	a2, t1, 24
	addi	a0, sp, 4
	sub	a1, a0, t1
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, 5
	addi	a0, a0, -480
	add	a0, a0, a6
	li	a7, 214
	li	a1, 0
	li	a2, 0
	#APP
	ecall
	#NO_APP
	sub	a3, a0, a6
	srai	a0, a3, 31
	li	a1, 10
	sb	a1, 27(sp)
	li	t1, -23
	addi	a1, sp, 26
	lui	a4, 838861
	addi	t0, a4, -819
	addi	a7, a4, -820
.LBB0_51:                               # =>This Inner Loop Header: Depth=1
	srli	s0, a3, 1
	slli	a5, a0, 31
	or	a5, a5, s0
	srli	a4, a0, 1
	add	s0, a5, a4
	sltu	a2, s0, a5
	add	a2, a2, s0
	mulhu	s0, a2, t0
	srli	s1, s0, 2
	andi	s0, s0, -4
	add	s0, s0, s1
	sub	a2, a2, s0
	sub	s1, a5, a2
	mul	t2, s1, a7
	mulhu	s0, s1, t0
	add	t2, t2, s0
	sltu	a2, a5, a2
	sub	a4, a4, a2
	mul	a2, a4, t0
	seqz	a0, a0
	add	a2, a2, t2
	slli	a4, s1, 1
	sub	a4, a3, a4
	sltiu	a3, a3, 10
	mul	a5, s1, t0
	ori	a4, a4, 48
	sb	a4, 0(a1)
	and	a4, a0, a3
	addi	t1, t1, 1
	addi	a1, a1, -1
	mv	a3, a5
	mv	a0, a2
	beqz	a4, .LBB0_51
# %bb.52:
	li	a4, 0
	addi	a2, t1, 24
	addi	a0, sp, 4
	sub	a1, a0, t1
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, 1
	addi	a0, a0, 904
	add	a0, a0, a6
	mv	a1, a6
.LBB0_53:                               # =>This Inner Loop Header: Depth=1
	lbu	a2, 0(a1)
	slli	a3, a4, 5
	sub	a3, a3, a4
	addi	a1, a1, 1
	add	a4, a3, a2
	bne	a1, a0, .LBB0_53
# %bb.54:
	li	s0, 0
	li	a0, 10
	sb	a0, 27(sp)
	li	t1, -23
	addi	a1, sp, 26
	lui	a3, 838861
	addi	t0, a3, -819
	addi	a7, a3, -820
.LBB0_55:                               # =>This Inner Loop Header: Depth=1
	srli	a3, a4, 1
	slli	s1, s0, 31
	or	a3, a3, s1
	srli	a5, s0, 1
	add	s1, a3, a5
	sltu	a2, s1, a3
	add	a2, a2, s1
	mulhu	s1, a2, t0
	srli	a0, s1, 2
	andi	s1, s1, -4
	add	a0, a0, s1
	sub	a2, a2, a0
	sub	a0, a3, a2
	mul	t2, a0, a7
	mulhu	s1, a0, t0
	add	t2, t2, s1
	sltu	a2, a3, a2
	sub	a5, a5, a2
	mul	a2, a5, t0
	seqz	a3, s0
	add	s0, t2, a2
	slli	a2, a0, 1
	sub	a2, a4, a2
	sltiu	a4, a4, 10
	mul	a0, a0, t0
	ori	a2, a2, 48
	sb	a2, 0(a1)
	and	a3, a3, a4
	addi	t1, t1, 1
	addi	a1, a1, -1
	mv	a4, a0
	beqz	a3, .LBB0_55
# %bb.56:
	li	a4, 0
	addi	a2, t1, 24
	addi	a0, sp, 4
	sub	a1, a0, t1
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, 2
	add	a0, a0, a6
	lui	a1, 5
	addi	a1, a1, -480
	add	a1, a1, a6
.LBB0_57:                               # =>This Inner Loop Header: Depth=1
	lbu	a2, 0(a0)
	slli	a3, a4, 5
	sub	a3, a3, a4
	addi	a0, a0, 1
	add	a4, a3, a2
	bne	a0, a1, .LBB0_57
# %bb.58:
	li	s0, 0
	li	a0, 10
	sb	a0, 27(sp)
	li	t2, -23
	addi	a1, sp, 26
	lui	a3, 838861
	addi	t0, a3, -819
	addi	a7, a3, -820
.LBB0_59:                               # =>This Inner Loop Header: Depth=1
	srli	a3, a4, 1
	slli	s1, s0, 31
	or	a3, a3, s1
	srli	a5, s0, 1
	add	s1, a3, a5
	sltu	a2, s1, a3
	add	a2, a2, s1
	mulhu	s1, a2, t0
	srli	t1, s1, 2
	andi	s1, s1, -4
	add	t1, t1, s1
	sub	a2, a2, t1
	sub	s1, a3, a2
	mul	t1, s1, a7
	mulhu	a0, s1, t0
	add	a0, a0, t1
	sltu	a2, a3, a2
	sub	a5, a5, a2
	mul	a2, a5, t0
	seqz	a3, s0
	add	s0, a0, a2
	slli	a0, s1, 1
	sub	a0, a4, a0
	sltiu	a2, a4, 10
	mul	a4, s1, t0
	ori	a0, a0, 48
	sb	a0, 0(a1)
	and	a2, a2, a3
	addi	t2, t2, 1
	addi	a1, a1, -1
	beqz	a2, .LBB0_59
# %bb.60:
	addi	a2, t2, 24
	addi	a0, sp, 4
	sub	a1, a0, t2
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a7, 214
	lui	a0, 1
	li	a1, 0
	li	a2, 0
	#APP
	ecall
	#NO_APP
	sub	a3, a0, a6
	srai	a0, a3, 31
	li	a1, 10
	sb	a1, 27(sp)
	li	t1, -23
	addi	a1, sp, 26
	lui	a4, 838861
	addi	t0, a4, -819
	addi	a7, a4, -820
.LBB0_61:                               # =>This Inner Loop Header: Depth=1
	srli	s0, a3, 1
	slli	a5, a0, 31
	or	a5, a5, s0
	srli	a4, a0, 1
	add	s0, a5, a4
	sltu	a2, s0, a5
	add	a2, a2, s0
	mulhu	s0, a2, t0
	srli	s1, s0, 2
	andi	s0, s0, -4
	add	s0, s0, s1
	sub	a2, a2, s0
	sub	s1, a5, a2
	mul	t2, s1, a7
	mulhu	s0, s1, t0
	add	t2, t2, s0
	sltu	a2, a5, a2
	sub	a4, a4, a2
	mul	a2, a4, t0
	seqz	a0, a0
	add	a2, a2, t2
	slli	a4, s1, 1
	sub	a4, a3, a4
	sltiu	a3, a3, 10
	mul	a5, s1, t0
	ori	a4, a4, 48
	sb	a4, 0(a1)
	and	a4, a0, a3
	addi	t1, t1, 1
	addi	a1, a1, -1
	mv	a3, a5
	mv	a0, a2
	beqz	a4, .LBB0_61
# %bb.62:
	addi	a2, t1, 24
	addi	a0, sp, 4
	sub	a1, a0, t1
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a7, 214
	li	a1, 0
	li	a2, 0
	mv	a0, a6
	#APP
	ecall
	#NO_APP
	sub	s1, a0, a6
	srai	a4, s1, 31
	li	a0, 10
	sb	a0, 27(sp)
	li	t0, -23
	addi	a1, sp, 26
	lui	a3, 838861
	addi	a7, a3, -819
	addi	a6, a3, -820
.LBB0_63:                               # =>This Inner Loop Header: Depth=1
	srli	s0, s1, 1
	slli	a5, a4, 31
	or	a5, a5, s0
	srli	a3, a4, 1
	add	s0, a5, a3
	sltu	a2, s0, a5
	add	a2, a2, s0
	mulhu	s0, a2, a7
	srli	a0, s0, 2
	andi	s0, s0, -4
	add	a0, a0, s0
	sub	a2, a2, a0
	sub	a0, a5, a2
	mul	t1, a0, a6
	mulhu	s0, a0, a7
	add	t1, t1, s0
	sltu	a2, a5, a2
	sub	a3, a3, a2
	mul	a2, a3, a7
	seqz	a3, a4
	add	a4, t1, a2
	slli	a2, a0, 1
	sub	a2, s1, a2
	sltiu	a5, s1, 10
	mul	s1, a0, a7
	ori	a0, a2, 48
	sb	a0, 0(a1)
	and	a3, a3, a5
	addi	t0, t0, 1
	addi	a1, a1, -1
	beqz	a3, .LBB0_63
# %bb.64:
	li	s6, 0
	li	s8, 0
	li	s0, 0
	addi	a2, t0, 24
	addi	a6, sp, 4
	sub	a1, a6, t0
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	sw	zero, 32(sp)
	sw	zero, 28(sp)
	sw	zero, 24(sp)
	sw	zero, 20(sp)
	sw	zero, 16(sp)
	sw	zero, 12(sp)
	sw	zero, 8(sp)
	sw	zero, 4(sp)
	li	a5, 40
	lui	a0, 67109
	addi	t1, a0, -557
	li	t2, 500
	li	t3, 37
	lui	t4, %hi(unused)
	addi	t5, t4, %lo(unused)
	li	t6, 400
.LBB0_65:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_68 Depth 2
                                        #     Child Loop BB0_75 Depth 2
                                        #     Child Loop BB0_77 Depth 2
	slli	a0, s0, 2
	add	a0, a0, s0
	andi	a0, a0, 7
	slli	a0, a0, 2
	add	s2, a6, a0
	lw	a0, 0(s2)
	beqz	a0, .LBB0_67
# %bb.66:                               #   in Loop: Header=BB0_65 Depth=1
	lw	a1, %lo(unused)(t4)
	addi	a2, a0, -8
	sw	a1, -8(a0)
	sw	a2, %lo(unused)(t4)
.LBB0_67:                               #   in Loop: Header=BB0_65 Depth=1
	mulhu	a0, s6, t1
	srli	a0, a0, 5
	mul	a0, a0, t2
	sub	s4, a5, a0
	mul	a0, s0, t3
	mulhu	a1, a0, t1
	srli	a1, a1, 5
	mul	a1, a1, t2
	sub	a0, a0, a1
	addi	a0, a0, 55
	andi	s1, a0, 1008
	mv	a0, t5
.LBB0_68:                               #   Parent Loop BB0_65 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	mv	a1, a0
	lw	a0, 0(a0)
                                        # implicit-def: $x14
	beqz	a0, .LBB0_71
# %bb.69:                               #   in Loop: Header=BB0_68 Depth=2
	lw	a2, 4(a0)
	blt	a2, s1, .LBB0_68
# %bb.70:                               #   in Loop: Header=BB0_65 Depth=1
	lw	a2, 0(a0)
	sw	a2, 0(a1)
	addi	a4, a0, 8
.LBB0_71:                               #   in Loop: Header=BB0_65 Depth=1
	bnez	a0, .LBB0_74
# %bb.72:                               #   in Loop: Header=BB0_65 Depth=1
	li	a4, 0
	li	a7, 214
	li	a1, 0
	li	a2, 0
	#APP
	ecall
	#NO_APP
	mv	t0, a0
	addi	s7, a0, 8
	add	s5, s7, s1
	li	a7, 214
	li	a1, 0
	li	a2, 0
	mv	a0, s5
	#APP
	ecall
	#NO_APP
	bne	s5, a0, .LBB0_74
# %bb.73:                               #   in Loop: Header=BB0_65 Depth=1
	sw	s1, 4(t0)
	mv	a4, s7
.LBB0_74:                               #   in Loop: Header=BB0_65 Depth=1
	sw	a4, 0(s2)
	add	s4, s4, a4
	mv	a0, s0
	mv	a1, a4
.LBB0_75:                               #   Parent Loop BB0_65 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	sb	a0, 0(a1)
	addi	a1, a1, 1
	addi	a0, a0, 7
	bne	a1, s4, .LBB0_75
# %bb.76:                               #   in Loop: Header=BB0_65 Depth=1
	li	a0, 0
.LBB0_77:                               #   Parent Loop BB0_65 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lbu	a1, 0(a4)
	slli	a2, a0, 5
	sub	a0, a2, a0
	addi	a4, a4, 1
	add	a0, a0, a1
	bne	a4, s4, .LBB0_77
# %bb.78:                               #   in Loop: Header=BB0_65 Depth=1
	add	s8, s8, a0
	addi	s0, s0, 1
	addi	a5, a5, 37
	addi	s6, s6, 37
	bne	s0, t6, .LBB0_65
# %bb.79:
	li	s0, 0
	li	a0, 10
	sb	a0, 59(sp)
	li	t0, -23
	addi	a1, sp, 58
	lui	a5, 838861
	addi	a7, a5, -819
	addi	a6, a5, -820
.LBB0_80:                               # =>This Inner Loop Header: Depth=1
	srli	a5, s8, 1
	slli	a4, s0, 31
	or	a4, a4, a5
	srli	s1, s0, 1
	add	a5, a4, s1
	sltu	a3, a5, a4
	add	a3, a3, a5
	mulhu	a5, a3, a7
	srli	a2, a5, 2
	andi	a5, a5, -4
	add	a2, a2, a5
	sub	a3, a3, a2
	sub	a2, a4, a3
	mul	a5, a2, a6
	mulhu	a0, a2, a7
	add	a0, a0, a5
	sltu	a3, a4, a3
	sub	s1, s1, a3
	mul	a3, s1, a7
	seqz	a4, s0
	add	s0, a0, a3
	slli	a0, a2, 1
	sub	a0, s8, a0
	sltiu	a3, s8, 10
	mul	s8, a2, a7
	ori	a0, a0, 48
	sb	a0, 0(a1)
	and	a3, a3, a4
	addi	t0, t0, 1
	addi	a1, a1, -1
	beqz	a3, .LBB0_80
# %bb.81:
	li	s10, 0
	li	s9, 0
	addi	a2, t0, 24
	addi	a0, sp, 36
	sub	a1, a0, t0
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	addi	s2, sp, 26
	lui	a0, 24
	addi	s6, a0, 1696
	addi	s4, a0, 696
	li	s5, 10
	lui	s11, 838861
	addi	s7, sp, 4
	li	s8, 40
.LBB0_82:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_83 Depth 2
                                        #     Child Loop BB0_85 Depth 2
                                        #     Child Loop BB0_87 Depth 2
                                        #     Child Loop BB0_89 Depth 2
                                        #     Child Loop BB0_91 Depth 2
                                        #     Child Loop BB0_93 Depth 2
	li	a0, 222
	li	a3, 3
	li	a4, 33
	li	a5, -1
	li	a1, 0
	mv	a2, s6
	call	sys6
	li	a7, 0
	addi	a3, a0, 100
	mv	a2, a0
.LBB0_83:                               #   Parent Loop BB0_82 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lbu	a4, 0(a2)
	slli	a5, a7, 5
	sub	a1, a5, a7
	addi	a2, a2, 1
	add	a7, a1, a4
	bne	a2, a3, .LBB0_83
# %bb.84:                               #   in Loop: Header=BB0_82 Depth=1
	li	a1, 0
	add	s0, a0, s4
	add	a6, a0, s6
	mv	a5, s0
.LBB0_85:                               #   Parent Loop BB0_82 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lbu	a2, 0(a5)
	slli	a4, a1, 5
	sub	a1, a4, a1
	addi	a5, a5, 1
	add	a1, a1, a2
	bne	a5, a6, .LBB0_85
# %bb.86:                               #   in Loop: Header=BB0_82 Depth=1
	mv	a5, s9
	mv	s1, a0
.LBB0_87:                               #   Parent Loop BB0_82 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	sb	a5, 0(s1)
	addi	s1, s1, 1
	addi	a5, a5, 7
	bne	s1, a3, .LBB0_87
# %bb.88:                               #   in Loop: Header=BB0_82 Depth=1
	mv	a3, s9
.LBB0_89:                               #   Parent Loop BB0_82 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	sb	a3, 0(s0)
	addi	s0, s0, 1
	addi	a3, a3, 7
	bne	s0, a6, .LBB0_89
# %bb.90:                               #   in Loop: Header=BB0_82 Depth=1
	li	t0, 0
	mv	a5, a0
.LBB0_91:                               #   Parent Loop BB0_82 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lbu	a2, 0(a5)
	slli	a4, t0, 5
	sub	a3, a4, t0
	addi	a5, a5, 1
	add	t0, a3, a2
	bne	a5, a6, .LBB0_91
# %bb.92:                               #   in Loop: Header=BB0_82 Depth=1
	add	a7, a7, s10
	add	s10, a7, a1
	li	a7, 215
	mv	a1, s6
	li	a2, 0
	#APP
	ecall
	#NO_APP
	srai	s1, a0, 31
	sb	s5, 27(sp)
	li	a7, -23
	mv	a2, s2
.LBB0_93:                               #   Parent Loop BB0_82 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	srli	a5, a0, 1
	slli	a4, s1, 31
	or	a4, a4, a5
	srli	a6, s1, 1
	add	a5, a4, a6
	sltu	a3, a5, a4
	add	a3, a3, a5
	addi	a5, s11, -819
	mulhu	s0, a3, a5
	srli	a1, s0, 2
	andi	s0, s0, -4
	add	a1, a1, s0
	sub	a3, a3, a1
	sub	a1, a4, a3
	addi	s0, s11, -820
	mul	t1, a1, s0
	mulhu	s0, a1, a5
	add	t1, t1, s0
	sltu	a3, a4, a3
	sub	a3, a6, a3
	mul	a3, a3, a5
	seqz	a4, s1
	add	s1, t1, a3
	slli	a3, a1, 1
	sub	a3, a0, a3
	sltiu	a0, a0, 10
	mul	a1, a1, a5
	ori	a3, a3, 48
	sb	a3, 0(a2)
	and	a4, a4, a0
	addi	a7, a7, 1
	addi	a2, a2, -1
	mv	a0, a1
	beqz	a4, .LBB0_93
# %bb.94:                               #   in Loop: Header=BB0_82 Depth=1
	addi	a2, a7, 24
	sub	a1, s7, a7
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	addi	s9, s9, 1
	add	s10, s10, t0
	bne	s9, s8, .LBB0_82
# %bb.95:
	li	s1, 0
	li	a0, 10
	sb	a0, 27(sp)
	li	a0, -23
	addi	a1, sp, 26
	lui	a3, 838861
	addi	a7, a3, -819
	addi	a6, a3, -820
.LBB0_96:                               # =>This Inner Loop Header: Depth=1
	srli	a5, s10, 1
	slli	a4, s1, 31
	or	a4, a4, a5
	srli	s0, s1, 1
	add	a5, a4, s0
	sltu	a3, a5, a4
	add	a3, a3, a5
	mulhu	a5, a3, a7
	srli	a2, a5, 2
	andi	a5, a5, -4
	add	a2, a2, a5
	sub	a3, a3, a2
	sub	a2, a4, a3
	mul	t0, a2, a6
	mulhu	a5, a2, a7
	add	a5, a5, t0
	sltu	a3, a4, a3
	sub	s0, s0, a3
	mul	a3, s0, a7
	seqz	a4, s1
	add	s1, a5, a3
	slli	a3, a2, 1
	sub	a3, s10, a3
	sltiu	a5, s10, 10
	mul	s10, a2, a7
	ori	a2, a3, 48
	sb	a2, 0(a1)
	and	a4, a4, a5
	addi	a0, a0, 1
	addi	a1, a1, -1
	beqz	a4, .LBB0_96
# %bb.97:
	addi	a2, a0, 24
	addi	a1, sp, 4
	sub	a1, a1, a0
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 222
	lui	a2, 2
	li	a3, 3
	li	a4, 34
	li	a5, -1
	lui	s0, 2
	li	a1, 0
	call	sys6
	mv	a1, a0
	li	a0, 0
.LBB0_98:                               # =>This Inner Loop Header: Depth=1
	slli	a2, a0, 3
	sub	a2, a2, a0
	addi	a2, a2, 9
	add	a3, a1, a0
	addi	a0, a0, 1
	sb	a2, 0(a3)
	bne	a0, s0, .LBB0_98
# %bb.99:
	li	s0, 0
	lui	a0, 2
	add	a0, a0, a1
	mv	a2, a1
.LBB0_100:                              # =>This Inner Loop Header: Depth=1
	lbu	a3, 0(a2)
	slli	a4, s0, 5
	sub	a4, a4, s0
	addi	a2, a2, 1
	add	s0, a4, a3
	bne	a2, a0, .LBB0_100
# %bb.101:
	li	a0, 216
	lui	a2, 2
	lui	a3, 20
	li	a4, 1
	lui	s2, 2
	li	a5, 0
	call	sys6
	mv	s4, a0
	li	a0, 0
	add	a1, s4, s2
	mv	a2, s4
.LBB0_102:                              # =>This Inner Loop Header: Depth=1
	lbu	a3, 0(a2)
	slli	a4, a0, 5
	sub	a0, a4, a0
	addi	a2, a2, 1
	add	a0, a0, a3
	bne	a2, a1, .LBB0_102
# %bb.103:
	li	a3, 0
	li	a1, 10
	sb	a1, 27(sp)
	xor	a0, a0, s0
	seqz	a0, a0
	addi	a0, a0, 48
	addi	a1, sp, 26
	sb	a0, 26(sp)
	li	a2, 2
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, 2
	add	a0, a0, s4
	lui	a2, 20
	add	a2, a2, s4
.LBB0_104:                              # =>This Inner Loop Header: Depth=1
	lbu	a4, 0(a0)
	slli	a5, a3, 5
	sub	a3, a5, a3
	addi	a0, a0, 1
	add	a3, a3, a4
	bne	a0, a2, .LBB0_104
# %bb.105:
	li	a4, 0
	li	a0, 10
	sb	a0, 27(sp)
	li	t1, -23
	lui	a5, 838861
	addi	a7, a5, -819
	addi	a6, a5, -820
.LBB0_106:                              # =>This Inner Loop Header: Depth=1
	srli	s0, a3, 1
	slli	a5, a4, 31
	or	a5, a5, s0
	srli	s1, a4, 1
	add	s0, a5, s1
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
	sub	s1, s1, a2
	mul	a2, s1, a7
	seqz	a4, a4
	add	a0, a0, a2
	slli	a2, s0, 1
	sub	a2, a3, a2
	sltiu	a3, a3, 10
	mul	a5, s0, a7
	ori	a2, a2, 48
	sb	a2, 0(a1)
	and	a2, a4, a3
	addi	t1, t1, 1
	addi	a1, a1, -1
	mv	a3, a5
	mv	a4, a0
	beqz	a2, .LBB0_106
# %bb.107:
	addi	a2, t1, 24
	addi	a0, sp, 4
	sub	a1, a0, t1
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 216
	lui	a2, 20
	lui	a3, 1
	mv	a1, s4
	li	a4, 0
	li	a5, 0
	call	sys6
	sub	s1, a0, s4
	srai	a4, s1, 31
	li	a0, 10
	sb	a0, 27(sp)
	li	t0, -23
	addi	a1, sp, 26
	lui	a3, 838861
	addi	a7, a3, -819
	addi	a6, a3, -820
.LBB0_108:                              # =>This Inner Loop Header: Depth=1
	srli	s0, s1, 1
	slli	a5, a4, 31
	or	a5, a5, s0
	srli	a3, a4, 1
	add	s0, a5, a3
	sltu	a2, s0, a5
	add	a2, a2, s0
	mulhu	s0, a2, a7
	srli	a0, s0, 2
	andi	s0, s0, -4
	add	a0, a0, s0
	sub	a2, a2, a0
	sub	a0, a5, a2
	mul	t1, a0, a6
	mulhu	s0, a0, a7
	add	t1, t1, s0
	sltu	a2, a5, a2
	sub	a3, a3, a2
	mul	a2, a3, a7
	seqz	a3, a4
	add	a4, t1, a2
	slli	a2, a0, 1
	sub	a2, s1, a2
	sltiu	a5, s1, 10
	mul	s1, a0, a7
	ori	a0, a2, 48
	sb	a0, 0(a1)
	and	a3, a3, a5
	addi	t0, t0, 1
	addi	a1, a1, -1
	beqz	a3, .LBB0_108
# %bb.109:
	addi	a2, t0, 24
	addi	a0, sp, 4
	sub	a1, a0, t0
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 0
	lui	a1, 1
	add	a1, a1, s4
.LBB0_110:                              # =>This Inner Loop Header: Depth=1
	lbu	a2, 0(s4)
	slli	a3, a0, 5
	sub	a0, a3, a0
	addi	s4, s4, 1
	add	a0, a0, a2
	bne	s4, a1, .LBB0_110
# %bb.111:
	li	s0, 0
	li	a1, 10
	sb	a1, 27(sp)
	li	t1, -23
	addi	a2, sp, 26
	lui	a4, 838861
	addi	a7, a4, -819
	addi	a6, a4, -820
.LBB0_112:                              # =>This Inner Loop Header: Depth=1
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
	beqz	a4, .LBB0_112
# %bb.113:
	addi	a2, t1, 24
	addi	a0, sp, 4
	sub	a1, a0, t1
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 0
	lui	a1, 3
	add	a1, a1, s3
.LBB0_114:                              # =>This Inner Loop Header: Depth=1
	lbu	a2, 0(s3)
	slli	a3, a0, 5
	sub	a0, a3, a0
	addi	s3, s3, 1
	add	a0, a0, a2
	bne	s3, a1, .LBB0_114
# %bb.115:
	li	s0, 0
	li	a1, 10
	sb	a1, 27(sp)
	li	t1, -23
	addi	a2, sp, 26
	lui	a4, 838861
	addi	a7, a4, -819
	addi	a6, a4, -820
.LBB0_116:                              # =>This Inner Loop Header: Depth=1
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
	beqz	a4, .LBB0_116
# %bb.117:
	addi	a2, t1, 24
	addi	a0, sp, 4
	sub	a1, a0, t1
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 0
	lw	ra, 108(sp)                     # 4-byte Folded Reload
	lw	s0, 104(sp)                     # 4-byte Folded Reload
	lw	s1, 100(sp)                     # 4-byte Folded Reload
	lw	s2, 96(sp)                      # 4-byte Folded Reload
	lw	s3, 92(sp)                      # 4-byte Folded Reload
	lw	s4, 88(sp)                      # 4-byte Folded Reload
	lw	s5, 84(sp)                      # 4-byte Folded Reload
	lw	s6, 80(sp)                      # 4-byte Folded Reload
	lw	s7, 76(sp)                      # 4-byte Folded Reload
	lw	s8, 72(sp)                      # 4-byte Folded Reload
	lw	s9, 68(sp)                      # 4-byte Folded Reload
	lw	s10, 64(sp)                     # 4-byte Folded Reload
	lw	s11, 60(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 112
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.p2align	1                               # -- Begin function sys6
	.type	sys6,@function
sys6:                                   # @sys6
# %bb.0:
	mv	a6, a1
	mv	a7, a0
	mv	a1, a2
	mv	a2, a3
	mv	a3, a4
	mv	a4, a5
	li	a5, 0
	mv	a0, a6
	#APP
	ecall
	#NO_APP
	ret
.Lfunc_end1:
	.size	sys6, .Lfunc_end1-sys6
                                        # -- End function
	.type	unused,@object                  # @unused
	.section	.sbss,"aw",@nobits
	.p2align	2, 0x0
unused:
	.word	0
	.size	unused, 4

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
